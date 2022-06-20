From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: remove dependency on Nvidia
Date: Mon, 20 Jun 2022 07:46:58 +0000
Message-ID: <178287.rc901353906@nixpkgs.nixlore.dev>
In-Reply-To: <178287.patch.8b774f93f007@nixpkgs.nixlore.dev>
References: <178287@nixpkgs.nixlore.dev> <178287.patch.8b774f93f007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178287#discussion_r901353906
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8727,13 +8727,11 @@ with pkgs;
>    # https://github.com/hashicorp/nomad/blob/master/contributing/golang.md
>    nomad_1_2 = callPackage ../applications/networking/cluster/nomad/1.2.nix {
>      buildGoModule = buildGo117Module;
> -    inherit (linuxPackages) nvidia_x11;
> -    nvidiaGpuSupport = config.cudaSupport or false;
> +    inherit (linuxPackages);

Both of these lines can be removed.
```suggestion
```
