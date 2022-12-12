From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages: revert removal of `scandir` and `typing`
Date: Mon, 12 Dec 2022 17:25:08 +0000
Message-ID: <205808.rc1046135696@nixpkgs.nixlore.dev>
In-Reply-To: <205808@nixpkgs.nixlore.dev>
References: <205808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205808#discussion_r1046135696
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bleachbit/default.nix b/pkgs/applications/misc/bleachbit/default.nix
> @@ -7,6 +7,7 @@
>  , glib
>  , gtk3
>  , libnotify
> +, scandir ? null

This one can go for sure.
