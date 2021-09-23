From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Thu, 23 Sep 2021 15:49:18 +0000
Message-ID: <139144.rc714932156@nixpkgs.nixlore.dev>
In-Reply-To: <139144.rc714898697@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.rc714898697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r714932156
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -37,6 +33,7 @@
>  , x11Support ? stdenv.isLinux
>  , waylandSupport ? stdenv.isLinux
>  , libGL
> +, vulkanSupport ? false

Worth a comment I guess.
