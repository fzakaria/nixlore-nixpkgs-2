From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid/syncoid: Add package options
Date: Mon, 20 Mar 2023 08:57:11 +0000
Message-ID: <221964.rc1141799593@nixpkgs.nixlore.dev>
In-Reply-To: <221964.patch.1033d0f6ac13@nixpkgs.nixlore.dev>
References: <221964@nixpkgs.nixlore.dev> <221964.patch.1033d0f6ac13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221964#discussion_r1141799593
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -114,6 +114,15 @@ in
>    options.services.sanoid = {
>      enable = mkEnableOption (lib.mdDoc "Sanoid ZFS snapshotting service");
>  
> +    package = mkOption {

FYI, there is a helper function `mkPackageOption`.
