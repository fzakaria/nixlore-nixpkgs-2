From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Fri, 03 Sep 2021 02:06:56 +0000
Message-ID: <136537.rc701535636@nixpkgs.nixlore.dev>
In-Reply-To: <136537.patch.12e9ffc2db66@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev> <136537.patch.12e9ffc2db66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#discussion_r701535636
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

I haven't looked into these, but will do.
