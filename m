From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.java: init at 0.76.0
Date: Mon, 22 Mar 2021 22:14:06 +0000
Message-ID: <116941.rc599110860@nixpkgs.nixlore.dev>
In-Reply-To: <116941.rc599097521@nixpkgs.nixlore.dev>
References: <116941@nixpkgs.nixlore.dev> <116941.rc599097521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116941#discussion_r599110860
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -582,6 +582,20 @@ let
> [...]
> +          publisher = "redhat";
> +          version = "0.76.0";
> +          sha256 = "0xb9brki4s00piv4kqgz6idm16nk6x1j6502jljz7y9pif38z32y";
> +        };
> +        buildInputs = [ jdk ];
> +        meta = {
> +          license = lib.licenses.epl20;
> +          broken = lib.versionAtLeast "11" jdk.version;

#117291
