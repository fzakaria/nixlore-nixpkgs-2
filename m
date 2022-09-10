From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: 4.23.3 -> 4.23.4
Date: Sat, 10 Sep 2022 20:54:35 +0000
Message-ID: <190510.rc967702075@nixpkgs.nixlore.dev>
In-Reply-To: <190510.rc967530110@nixpkgs.nixlore.dev>
References: <190510@nixpkgs.nixlore.dev> <190510.rc967530110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190510#discussion_r967702075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
> @@ -58,6 +59,7 @@ buildPythonPackage rec {
>      hypothesis
>      vaa
>      urllib3
> +    flake8

I think we should skip this one test instead.
