From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: unstable-2021-01-25 -> 0.0.0+git20210426
Date: Mon, 10 May 2021 08:25:36 +0000
Message-ID: <122360.rc629143276@nixpkgs.nixlore.dev>
In-Reply-To: <122360.rc628919727@nixpkgs.nixlore.dev>
References: <122360@nixpkgs.nixlore.dev> <122360.rc628919727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122360#discussion_r629143276
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -1,46 +1,63 @@
> [...]
> +, dbus
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "feedbackd-unstable";
> -  version = "2021-01-25";
> +  pname = "feedbackd";
> +  version = "0.0.0+git20210426";

added
