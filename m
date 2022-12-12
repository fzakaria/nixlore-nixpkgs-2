From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99.3
Date: Mon, 12 Dec 2022 13:15:02 +0000
Message-ID: <203904.rc1045814667@nixpkgs.nixlore.dev>
In-Reply-To: <203904.patch.d8c8e9abb733@nixpkgs.nixlore.dev>
References: <203904@nixpkgs.nixlore.dev> <203904.patch.d8c8e9abb733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203904#discussion_r1045814667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10674,6 +10674,7 @@ with pkgs;
>    pocketbase = callPackage ../servers/pocketbase { };
>  
>    podman = callPackage ../applications/virtualization/podman/wrapper.nix { };
> +

```suggestion
```

thise packages are very closely related so it is fine to have no new line
