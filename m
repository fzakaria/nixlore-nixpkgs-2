From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Sun, 21 Nov 2021 04:20:53 +0000
Message-ID: <146568.rc753744951@nixpkgs.nixlore.dev>
In-Reply-To: <146568.rc753736717@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev> <146568.rc753736717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#discussion_r753744951
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yambar/default.nix b/pkgs/applications/misc/yambar/default.nix
> @@ -18,6 +18,7 @@
>  , wayland-protocols
>  , waylandSupport ? false

And please put the wayland packages in a conditional if possible
