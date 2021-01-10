From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Sun, 10 Jan 2021 17:21:22 +0000
Message-ID: <108960.rc554597131@nixpkgs.nixlore.dev>
In-Reply-To: <108960.patch.94c6f1a20034@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.patch.94c6f1a20034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r554597131
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21229,11 +21229,10 @@ in
> [...]
> -    docker_18_09
> -    docker_19_03;
> +    docker_20_10;
>  
> -  docker = docker_19_03;
> -  docker-edge = docker_19_03;
> +  docker = docker_20_10;
> +  docker-edge = docker_20_10;

Maybe it would be better to move this to `aliases.nix` file :thinking: ?
