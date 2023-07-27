From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: 5.15 -> 5.16, update URLs and statically compile tools
Date: Thu, 27 Jul 2023 03:01:52 +0000
Message-ID: <244348.rc1275680709@nixpkgs.nixlore.dev>
In-Reply-To: <244348.patch.4635b36ac862@nixpkgs.nixlore.dev>
References: <244348@nixpkgs.nixlore.dev> <244348.patch.4635b36ac862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244348#discussion_r1275680709
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -78,14 +81,14 @@ buildGoModule rec {
> [...]
>      rev-prefix = "lxd-";
>    };
>  
>    meta = with lib; {
>      description = "Daemon based on liblxc offering a REST API to manage containers";
> -    homepage = "https://linuxcontainers.org/lxd/";
> -    changelog = "https://github.com/lxc/lxd/releases/tag/lxd-${version}";
> +    homepage = "https://documentation.ubuntu.com/lxd/en/latest";

```suggestion
    homepage = "https://ubuntu.com/lxd";
```
