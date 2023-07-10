From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolliedelayxt.lv2: init at unstable-2017-10-25
Date: Mon, 10 Jul 2023 02:56:39 +0000
Message-ID: <180997.rc1257664210@nixpkgs.nixlore.dev>
In-Reply-To: <180997.patch.847f05202c60@nixpkgs.nixlore.dev>
References: <180997@nixpkgs.nixlore.dev> <180997.patch.847f05202c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180997#discussion_r1257664210
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2172,6 +2172,8 @@ with pkgs;
>  
>    bmap-tools = callPackage ../tools/misc/bmap-tools { };
>  
> +  bolliedelayxt.lv2 = callPackage ../applications/audio/bolliedelayxt.lv2 { };

```suggestion
  bolliedelayxt-lv2 = callPackage ../applications/audio/bolliedelayxt.lv2 { };
```
leaving it otherwise creates a nested attrset that makes the package disappear from search
