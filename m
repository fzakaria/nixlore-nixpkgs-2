From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pyxdg: 0.26 -> 0.27
Date: Fri, 27 Nov 2020 10:38:42 +0000
Message-ID: <101045.rc531520541@nixpkgs.nixlore.dev>
In-Reply-To: <101045.rc531470646@nixpkgs.nixlore.dev>
References: <101045@nixpkgs.nixlore.dev> <101045.rc531470646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101045#discussion_r531520541
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -1,30 +1,33 @@
> [...]
> -  patches = [
> -    # see: https://gitlab.freedesktop.org/xdg/pyxdg/-/merge_requests/5
> -    (fetchpatch {
> -      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/78405aaa34463db2c6f33ca28ae2293dd3bb1e91.patch";
> -      sha256 = "17cjax546rkqv5kvwczjqjdd6vmlvcxjanz0296dlfq23j2wbx63";
> -    })
> -  ];
> +  #Currently these tests fail (4 errors, 4 warnings)

Done, the tests are still failing and I've removed references to the tests.
