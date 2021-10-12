From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose2: init at 2.0.1
Date: Tue, 12 Oct 2021 18:05:13 +0000
Message-ID: <141366.rc727375967@nixpkgs.nixlore.dev>
In-Reply-To: <141366.patch.44f6897efbbb@nixpkgs.nixlore.dev>
References: <141366@nixpkgs.nixlore.dev> <141366.patch.44f6897efbbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141366#discussion_r727375967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24173,6 +24173,7 @@ with pkgs;
>    afterburn = callPackage ../tools/admin/afterburn {};
>  
>    docker-buildx = callPackage ../applications/virtualization/docker/buildx.nix { };
> +  docker-compose2 = callPackage ../applications/virtualization/docker/compose.nix { };

```suggestion
  docker-compose_2 = callPackage ../applications/virtualization/docker/compose.nix { };
```
