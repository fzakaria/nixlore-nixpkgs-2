From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] spyder: 5.4.2 -> 5.4.5
Date: Sat, 02 Sep 2023 08:49:41 +0000
Message-ID: <247752.rc1313783477@nixpkgs.nixlore.dev>
In-Reply-To: <247752.rc1313643116@nixpkgs.nixlore.dev>
References: <247752@nixpkgs.nixlore.dev> <247752.rc1313643116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247752#discussion_r1313783477
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
> @@ -99,6 +92,7 @@ buildPythonPackage rec {
>      textdistance
>      three-merge
>      watchdog
> +    yapf

Probably not, but `lilv` is currently broken on staging, so I will have to wait to rebuild.
