From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: unstable-2021-01-25 -> 0.0.0+git20210426
Date: Sun, 09 May 2021 21:55:38 +0000
Message-ID: <122360.rc628948674@nixpkgs.nixlore.dev>
In-Reply-To: <122360.rc628919727@nixpkgs.nixlore.dev>
References: <122360@nixpkgs.nixlore.dev> <122360.rc628919727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122360#discussion_r628948674
X-GitHub-Login: jtojnar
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

Well, technically, those are downstream releases (packages from Debian) but since they are maintained by upstream in the upstream repo and tags are created for them, it is easier for us to just use them.

Though, maybe this fact would deserve a comment.
