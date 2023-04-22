From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add 6 vscode extensions
Date: Sat, 22 Apr 2023 16:36:06 +0000
Message-ID: <227581.rc1174436270@nixpkgs.nixlore.dev>
In-Reply-To: <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev> <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581#discussion_r1174436270
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1121,6 +1162,23 @@ let
> [...]
> +        mktplcRef = {
> +          publisher = "ExiaHuang";
> +          name = "dictionary";
> +          version = "0.0.2";
> +          sha256 = "sha256-caNcbDTB/F2mdlGpfIfJv13lzY5Wwj7p7r8dAte9+3A=";
> +        };
> +        meta = {
> +          description   = "A vscode extension of using chinese-english dictonary in right-click menu";

Please be consistent with other extension.
