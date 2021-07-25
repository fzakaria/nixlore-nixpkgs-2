From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sage: 9.3 -> 9.4
Date: Sun, 25 Jul 2021 07:25:00 +0000
Message-ID: <130396.rc676099339@nixpkgs.nixlore.dev>
In-Reply-To: <130396.patch.0e94271c4b83@nixpkgs.nixlore.dev>
References: <130396@nixpkgs.nixlore.dev> <130396.patch.0e94271c4b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130396#discussion_r676099339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4409,6 +4409,8 @@ in {
>  
>    memcached = callPackage ../development/python-modules/memcached { };
>  
> +  memory_allocator = callPackage ../development/python-modules/memory_allocator { };

```suggestion
  memory-allocator = callPackage ../development/python-modules/memor-allocator { };
```
