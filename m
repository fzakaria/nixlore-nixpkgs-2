From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Sun, 10 Jan 2021 20:31:41 +0000
Message-ID: <108960.rc554618827@nixpkgs.nixlore.dev>
In-Reply-To: <108960.rc554597131@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.rc554597131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r554618827
X-GitHub-Login: SuperSandro2000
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

This could change in the future when they start builds for 21.04.
