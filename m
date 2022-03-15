From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borg-sans-mono: init at 0.2.0
Date: Tue, 15 Mar 2022 09:25:52 +0000
Message-ID: <164177.rc826749791@nixpkgs.nixlore.dev>
In-Reply-To: <164177.patch.ae3cb6ac7012@nixpkgs.nixlore.dev>
References: <164177@nixpkgs.nixlore.dev> <164177.patch.ae3cb6ac7012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164177#discussion_r826749791
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2381,6 +2381,8 @@ with pkgs;
>  
>    borgmatic = callPackage ../tools/backup/borgmatic { };
>  
> +  borg-sans-mono_ttf = callPackage ../data/fonts/borg-sans-mono { };

```suggestion
  borg-sans-mono = callPackage ../data/fonts/borg-sans-mono { };
```

I'd just call it `borg-sans-mono`, there's only a handful of files that use `_ttf`, some of which have other versions
