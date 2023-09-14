From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djent: init at 1.0
Date: Thu, 14 Sep 2023 08:47:22 +0000
Message-ID: <245719.rc1325602404@nixpkgs.nixlore.dev>
In-Reply-To: <245719@nixpkgs.nixlore.dev>
References: <245719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245719#discussion_r1325602404
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40373,6 +40373,8 @@ with pkgs;
>  
>    djenrandom = callPackage ../tools/misc/djenrandom { };
>  
> +  djent = callPackage ../by-name/dj/djent/package.nix { };

Now that the package is in `by-name` we don't need this anymore. The package attribute is automatically constructed. One of the compelling benefits of the by-name approach is that we don't need all-packages anymore.
