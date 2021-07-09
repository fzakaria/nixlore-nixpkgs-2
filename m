From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] EmptyEpsilon: 2021.03.31 -> 2021.06.23
Date: Fri, 09 Jul 2021 10:44:13 +0000
Message-ID: <129739.rc666856242@nixpkgs.nixlore.dev>
In-Reply-To: <129739.patch.3236d09c3970@nixpkgs.nixlore.dev>
References: <129739@nixpkgs.nixlore.dev> <129739.patch.3236d09c3970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129739#discussion_r666856242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/empty-epsilon/0001-bundle-system-glm-in-seriousproton.patch b/pkgs/games/empty-epsilon/0001-bundle-system-glm-in-seriousproton.patch
> @@ -0,0 +1,35 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -81,6 +81,9 @@ if(NOT ${SFML_FOUND})
> +     )
> + endif()
> +
> ++
> ++find_package(glm )

```suggestion
+find_package(glm)
```
