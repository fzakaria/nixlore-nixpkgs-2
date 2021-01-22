From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare-pack: Init at 0.4.0
Date: Fri, 22 Jan 2021 10:56:35 +0000
Message-ID: <110461.rc562552447@nixpkgs.nixlore.dev>
In-Reply-To: <110461.rc562551038@nixpkgs.nixlore.dev>
References: <110461@nixpkgs.nixlore.dev> <110461.rc562551038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110461#discussion_r562552447
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -570,6 +570,15 @@ let
> [...]
>  
> +      ms-vsliveshare.vsliveshare-pack = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vsliveshare-pack";
> +          publisher = "ms-vsliveshare";
> +          version = "0.4.0";
> +          sha256 = "sha256-xTdfOqdypAaWpmtYIM0H7gwCy1jXNl5+HarvVW/3AiY=";
> +        };

[See here](https://github.com/NixOS/nixpkgs/pull/110461#issuecomment-765319578). I would add the license to the project but it isn't listed on spdx 🤔
