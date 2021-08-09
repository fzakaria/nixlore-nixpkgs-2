From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-fish: init at 7+unstable=2021-03-03
Date: Mon, 09 Aug 2021 09:19:07 +0000
Message-ID: <117532.rc685035560@nixpkgs.nixlore.dev>
In-Reply-To: <117532.patch.224e516ccb02@nixpkgs.nixlore.dev>
References: <117532@nixpkgs.nixlore.dev> <117532.patch.224e516ccb02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117532#discussion_r685035560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10543,6 +10543,7 @@ with pkgs;
>    es = callPackage ../shells/es { };
>  
>    fish = callPackage ../shells/fish { };
> +  oh-my-fish = callPackage ../shells/fish/oh-my-fish { };

```suggestion
  fish = callPackage ../shells/fish { };

  oh-my-fish = callPackage ../shells/fish/oh-my-fish { };
```
