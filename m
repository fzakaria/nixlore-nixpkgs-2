From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.java: init at 0.76.0
Date: Fri, 19 Mar 2021 17:10:17 +0000
Message-ID: <116941.rc597844678@nixpkgs.nixlore.dev>
In-Reply-To: <116941.patch.be9a983b6629@nixpkgs.nixlore.dev>
References: <116941@nixpkgs.nixlore.dev> <116941.patch.be9a983b6629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116941#discussion_r597844678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -582,6 +582,19 @@ let
> [...]
> +      redhat.java = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "java";
> +          publisher = "redhat";
> +          version = "0.76.0";
> +          sha256 = "0xb9brki4s00piv4kqgz6idm16nk6x1j6502jljz7y9pif38z32y";
> +        };
> +        buildInputs = assert lib.versionAtLeast jdk.version "11"; [ jdk ];

Can we use broken instead?
