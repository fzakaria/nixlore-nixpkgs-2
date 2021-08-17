From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: enable enableUnifiedCgroupHierarchy
Date: Tue, 17 Aug 2021 19:51:03 +0000
Message-ID: <134365.rc690674957@nixpkgs.nixlore.dev>
In-Reply-To: <134365.rc689911507@nixpkgs.nixlore.dev>
References: <134365@nixpkgs.nixlore.dev> <134365.rc689911507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134365#discussion_r690674957
X-GitHub-Login: ngerstle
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

Definitely not- typo...
