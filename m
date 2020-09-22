From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t.py: init at 2020-04-11
Date: Tue, 22 Sep 2020 15:41:30 +0000
Message-ID: <98474.rc492840656@nixpkgs.nixlore.dev>
In-Reply-To: <98474.patch.78a9105d7532@nixpkgs.nixlore.dev>
References: <98474@nixpkgs.nixlore.dev> <98474.patch.78a9105d7532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98474#discussion_r492840656
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7307,6 +7307,8 @@ in
>  
>    t = callPackage ../tools/misc/t { };
>  
> +  t_py = callPackage ../applications/misc/t_py { };

```suggestion
  t_py = python3Packages.callPackage ../applications/misc/t_py { };
```
