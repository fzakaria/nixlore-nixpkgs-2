From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Sun, 08 Aug 2021 17:53:37 +0000
Message-ID: <131970.rc684808230@nixpkgs.nixlore.dev>
In-Reply-To: <131970.rc684795513@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.rc684795513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r684808230
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -15,17 +16,23 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fastnlo_toolkit";
> -  version = "2.3.1pre-2411";
> +  rev = "2823";

I was genuinely confused by the value of `rev` because it looks more like a short commit than a tag.

I understand your frustration. I don't feel strongly about this anymore since I've checked that git "commit-like" resolution behaves in a way that won't break the fetcher, but I would prefer not having to look that up.
