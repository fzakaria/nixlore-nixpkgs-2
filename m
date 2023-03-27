From: "randomnetcat" <randomnetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid/syncoid: Add package options
Date: Mon, 27 Mar 2023 16:07:33 +0000
Message-ID: <221964.rc1149479174@nixpkgs.nixlore.dev>
In-Reply-To: <221964.rc1141799593@nixpkgs.nixlore.dev>
References: <221964@nixpkgs.nixlore.dev> <221964.rc1141799593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221964#discussion_r1149479174
X-GitHub-Login: randomnetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -114,6 +114,15 @@ in
>    options.services.sanoid = {
>      enable = mkEnableOption (lib.mdDoc "Sanoid ZFS snapshotting service");
>  
> +    package = mkOption {

Updated, thanks.
