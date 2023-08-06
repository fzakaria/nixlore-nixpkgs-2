From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode: fix vscode-insiders on darwin
Date: Sun, 06 Aug 2023 01:24:23 +0000
Message-ID: <241697.rc1285140645@nixpkgs.nixlore.dev>
In-Reply-To: <241697.patch.abed19535ad4@nixpkgs.nixlore.dev>
References: <241697@nixpkgs.nixlore.dev> <241697.patch.abed19535ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241697#discussion_r1285140645
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -5,6 +5,12 @@
>  , nixosTests
>  , srcOnly
>  , isInsiders ? false
> +# sourceExecutableName is the name of the binary in the source archive over
> +# which we have no control and it is needed to run the insider version as
> +# documented in https://nixos.wiki/wiki/Visual_Studio_Code#Insiders_Build
> +# On MacOS the insider binary is still called code instead of code-insiders as
> +# of 04-07-2023.

Nit: Please use the international/ISO standard `YYYY-MM-DD` format here to be unambiguous.
