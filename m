From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: restore subliminal in python3 set
Date: Tue, 03 Aug 2021 05:47:08 +0000
Message-ID: <122853.rc681452351@nixpkgs.nixlore.dev>
In-Reply-To: <122853.patch.6ee84d8df04d@nixpkgs.nixlore.dev>
References: <122853@nixpkgs.nixlore.dev> <122853.patch.6ee84d8df04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122853#discussion_r681452351
X-GitHub-Login: davidak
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

what does this?
