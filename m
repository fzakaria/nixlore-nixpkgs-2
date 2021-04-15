From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] man-pages-posix: 2013-a -> 2017-a
Date: Thu, 15 Apr 2021 12:25:40 +0000
Message-ID: <119519.rc614022345@nixpkgs.nixlore.dev>
In-Reply-To: <119519.rc613997243@nixpkgs.nixlore.dev>
References: <119519@nixpkgs.nixlore.dev> <119519.rc613997243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119519#discussion_r614022345
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21299,6 +21299,8 @@ in
>  
>    man-pages = callPackage ../data/documentation/man-pages { };
>  
> +  man-pages-posix = callPackages ../data/documentation/man-pages-posix { };

Thanks, asleep at the wheel when doing that rename apparently.
