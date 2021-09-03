From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Fri, 03 Sep 2021 06:10:42 +0000
Message-ID: <136537.rc701609761@nixpkgs.nixlore.dev>
In-Reply-To: <136537.rc701535636@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev> <136537.rc701535636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#discussion_r701609761
X-GitHub-Login: Mindavi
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

Since it's a release candidate, you might be in time to get them fixed before the final release ;)
