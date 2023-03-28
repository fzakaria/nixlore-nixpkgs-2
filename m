From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid/syncoid: Add package options
Date: Tue, 28 Mar 2023 21:46:01 +0000
Message-ID: <221964.rc1151182010@nixpkgs.nixlore.dev>
In-Reply-To: <221964.patch.1033d0f6ac13@nixpkgs.nixlore.dev>
References: <221964@nixpkgs.nixlore.dev> <221964.patch.1033d0f6ac13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221964#discussion_r1151182010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -87,6 +87,8 @@ in
>    options.services.syncoid = {
>      enable = mkEnableOption (lib.mdDoc "Syncoid ZFS synchronization service");
>  
> +    package = lib.mkPackageOption pkgs "sanoid" {};

```suggestion
    package = lib.mkPackageOptionMD pkgs "sanoid" {};
```
