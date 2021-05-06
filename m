From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plugwise: 0.9.3 -> 0.9.4
Date: Thu, 06 May 2021 23:17:25 +0000
Message-ID: <121960.rc627824244@nixpkgs.nixlore.dev>
In-Reply-To: <121960.patch.a8a2a2362b75@nixpkgs.nixlore.dev>
References: <121960@nixpkgs.nixlore.dev> <121960.patch.a8a2a2362b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121960#discussion_r627824244
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugwise/default.nix b/pkgs/development/python-modules/plugwise/default.nix
> @@ -1,41 +1,42 @@
> [...]
>  , crcmod
>  , defusedxml
> -, pyserial
> -, pytz
> -, python-dateutil
> -, semver
> +, fetchFromGitHub
>  , jsonpickle

<s>Apparently needed in propagatedBuildinputs, as imports are failing in the home-assistant test run.</s>
