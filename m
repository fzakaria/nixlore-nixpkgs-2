From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Sun, 07 Nov 2021 13:18:08 +0000
Message-ID: <136537.rc744257288@nixpkgs.nixlore.dev>
In-Reply-To: <136537.rc701535636@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev> <136537.rc701535636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#discussion_r744257288
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -80,7 +88,8 @@ stdenv.mkDerivation rec {
>      "-Dgtk_doc=true"
>    ];
>  
> -  doCheck = true;
> +  # Tests failing?
> +  doCheck = false;

Tests failing is a known issue: https://gitlab.gnome.org/GNOME/calls/-/issues/258. I've added this as a comment.
