From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.QURI.vscode-squiggle: init at 0.5.0
Date: Fri, 10 Mar 2023 12:36:55 +0000
Message-ID: <196277.rc1132317018@nixpkgs.nixlore.dev>
In-Reply-To: <196277.rc1132311578@nixpkgs.nixlore.dev>
References: <196277@nixpkgs.nixlore.dev> <196277.rc1132311578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196277#discussion_r1132317018
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/squiggle/default.nix b/pkgs/applications/editors/vscode/extensions/squiggle/default.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, vscode-utils
> +}:
> +let
> +  version = "0.5.0";

Also, it is ideal to have an extra line (1) break between after `}:` before `vscode-utils.buildVscodeMarketplaceExtension`.
