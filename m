From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: improve zfs/docker support
Date: Fri, 09 Apr 2021 11:46:05 +0000
Message-ID: <118801.rc610561781@nixpkgs.nixlore.dev>
In-Reply-To: <118801.patch.03582eb6e3c6@nixpkgs.nixlore.dev>
References: <118801@nixpkgs.nixlore.dev> <118801.patch.03582eb6e3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118801#discussion_r610561781
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -77,14 +81,13 @@ in
>        enable = mkDefault true;
>      };
>  
> -    # TODO: disable this once k3s supports cgroupsv2, either by docker
> -    # supporting it, or their bundled containerd
> -    systemd.enableUnifiedCgroupHierarchy = false;

Ok. I am not sure about this bit anymore.
