From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 15:54:37 +0000
Message-ID: <104094.rc526997631@nixpkgs.nixlore.dev>
In-Reply-To: <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r526997631
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -550,6 +550,14 @@ in
>        '';
>      };
>  
> +    systemd.unifiedCgroupHierarchy = mkOption {

*bikeshed*: Can we call this `enableUnifiedCgroupHierarchy`  so it's the same naming scheme as the other boolean options in this module like `enableCgroupAccounting` ?
