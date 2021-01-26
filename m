From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] legendary-gl: 0.20.1 -> 0.20.6
Date: Tue, 26 Jan 2021 12:34:26 +0000
Message-ID: <110823.rc564476705@nixpkgs.nixlore.dev>
In-Reply-To: <110823.patch.f66079ba64af@nixpkgs.nixlore.dev>
References: <110823@nixpkgs.nixlore.dev> <110823.patch.f66079ba64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110823#discussion_r564476705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
> @@ -7,23 +7,27 @@
> [...]
>  
>    propagatedBuildInputs = [ requests ];
>  
>    disabled = pythonOlder "3.8";
>  
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "requests" ];

```suggestion
  pythonImportsCheck = [ "legendary" ];
```
