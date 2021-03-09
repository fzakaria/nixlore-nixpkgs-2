From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpalerter: init at 1.28.1
Date: Tue, 09 Mar 2021 08:13:42 +0000
Message-ID: <115474.rc590055716@nixpkgs.nixlore.dev>
In-Reply-To: <115474.patch.07ab899137f3@nixpkgs.nixlore.dev>
References: <115474@nixpkgs.nixlore.dev> <115474.patch.07ab899137f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115474#discussion_r590055716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -164,6 +164,8 @@ in
>  
>    bacnet-stack = callPackage ../tools/networking/bacnet-stack {};
>  
> +  bgpalerter = callPackage ../servers/monitoring/bgpalerter {};

```suggestion
  bgpalerter = callPackage ../servers/monitoring/bgpalerter { };
```
