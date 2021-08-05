From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: restore subliminal in python3 set
Date: Thu, 05 Aug 2021 14:52:14 +0000
Message-ID: <122853.rc683529793@nixpkgs.nixlore.dev>
In-Reply-To: <122853.rc681452351@nixpkgs.nixlore.dev>
References: <122853@nixpkgs.nixlore.dev> <122853.rc681452351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122853#discussion_r683529793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
> @@ -16,7 +16,7 @@
>  , appdirs
>  , rarfile
>  , pytz
> -, futures
> +, futures ? null

futures is only available in python2 IIRC.
