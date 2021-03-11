From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: init at 1.8.4
Date: Thu, 11 Mar 2021 11:45:41 +0000
Message-ID: <115909.rc592293184@nixpkgs.nixlore.dev>
In-Reply-To: <115909.patch.9b4a5f56ddc0@nixpkgs.nixlore.dev>
References: <115909@nixpkgs.nixlore.dev> <115909.patch.9b4a5f56ddc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115909#discussion_r592293184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1000,6 +1000,8 @@ in
>  
>    async = callPackage ../development/tools/async {};
>  
> +  async-profiler = callPackage ../development/tools/async-profiler {};

```suggestion
  async-profiler = callPackage ../development/tools/async-profiler { };
```
