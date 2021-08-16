From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: enable enableUnifiedCgroupHierarchy
Date: Mon, 16 Aug 2021 22:52:29 +0000
Message-ID: <134365.rc689911507@nixpkgs.nixlore.dev>
In-Reply-To: <134365.patch.f6b95b25c822@nixpkgs.nixlore.dev>
References: <134365@nixpkgs.nixlore.dev> <134365.patch.f6b95b25c822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134365#discussion_r689911507
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -93,12 +93,6 @@ in
>        enable = mkDefault true;
>      };
>  
> -    # TODO: disable this once k3s supports cgroupsv2, either by docker
> -    # supporting it, or their bundled containerd
> -    systemd.enableUnifiedCgroupHierarchy = false;
> -
> -    environment.systemPackages = [ config.services.k3s.package ];

intentional?
