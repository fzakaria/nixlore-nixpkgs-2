From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: add vscode-with-extensions compatibility
Date: Sat, 17 Jun 2023 13:34:27 +0000
Message-ID: <192889.rc1233063745@nixpkgs.nixlore.dev>
In-Reply-To: <192889.patch.53077eb1be9d@nixpkgs.nixlore.dev>
References: <192889@nixpkgs.nixlore.dev> <192889.patch.53077eb1be9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192889#discussion_r1233063745
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -241,6 +241,9 @@ in stdenv.mkDerivation rec {
>      prefetchYarnCache = lib.overrideDerivation yarnCache (d: {
>        outputHash = lib.fakeSha256;
>      });
> +    # vscode-with-extensions compatibility
> +    executableName = "code-server";
> +    longName = "Visual Studio Code Server";

Can you explain these lines?
