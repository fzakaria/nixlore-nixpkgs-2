From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appnope: Make available on non-Darwin, styling, update homepage
Date: Tue, 07 Mar 2023 19:06:56 +0000
Message-ID: <208545.rc1128421708@nixpkgs.nixlore.dev>
In-Reply-To: <208545.rc1125702172@nixpkgs.nixlore.dev>
References: <208545@nixpkgs.nixlore.dev> <208545.rc1125702172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208545#discussion_r1128421708
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appnope/default.nix b/pkgs/development/python-modules/appnope/default.nix
> @@ -1,21 +1,27 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
>    meta = {
>      description = "Disable App Nap on macOS";
> -    homepage    = "https://pypi.python.org/pypi/appnope";
> -    platforms   = lib.platforms.darwin;

Not sure if I'm the best person to maintain this Python module, or if "to fix this, you must sign up to maintain it" is the best approach, but if that's what it takes to get this merged then *sure*…
