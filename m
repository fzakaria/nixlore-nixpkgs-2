From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blocky: init at 0.17
Date: Tue, 25 Jan 2022 03:54:24 +0000
Message-ID: <156655.rc791336434@nixpkgs.nixlore.dev>
In-Reply-To: <156655.patch.85b23d7198ab@nixpkgs.nixlore.dev>
References: <156655@nixpkgs.nixlore.dev> <156655.patch.85b23d7198ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156655#discussion_r791336434
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24443,6 +24443,8 @@ with pkgs;
>  
>    bambootracker = libsForQt5.callPackage ../applications/audio/bambootracker { };
>  
> +  blocky = callPackage ../applications/networking/blocky { };

```suggestion
  blocky = callPackage ../applications/networking/blocky {
    buildGoModule = buildGo117Module;
  };
```
