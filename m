From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sat, 04 Sep 2021 09:35:28 +0000
Message-ID: <136107.rc702262205@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.6e4446e1868e@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.6e4446e1868e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r702262205
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -77,35 +77,251 @@ self: super: let
>        });
>      };
>  
> -in {
> +in rec {

this file does was removed on staging next, please move this to the main derivations and rebase.
