From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zict: disable python 2 and 3.5.
Date: Thu, 10 Sep 2020 02:48:21 +0000
Message-ID: <97605.rc486030660@nixpkgs.nixlore.dev>
In-Reply-To: <97605.patch.b2a4fd6aa98c@nixpkgs.nixlore.dev>
References: <97605@nixpkgs.nixlore.dev> <97605.patch.b2a4fd6aa98c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97605#discussion_r486030660
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
> @@ -38,6 +39,9 @@ buildPythonPackage rec {
>      requests
>    ];
>  
> +  # zict dependency is now python 3.6+ only

then dict should be marked accordingly, I wouldn't mark this as disabled just because a dependency doesn't work on it.

One example would be if someone override zict, streamz should still work.
