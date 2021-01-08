From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Fri, 08 Jan 2021 06:53:57 +0000
Message-ID: <106031.rc553772323@nixpkgs.nixlore.dev>
In-Reply-To: <106031.patch.e95eefb7fde6@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev> <106031.patch.e95eefb7fde6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#discussion_r553772323
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -107,6 +107,17 @@ let
>          '';
>        };
>  
> +      autoExpand = mkOption {

This looks like a new feature. It would be easier to review this PR and move it forward if you isolated this feature and opened a separate PR for it.
