From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pygame: marked broken for python >3.11
Date: Tue, 28 Feb 2023 13:59:42 +0000
Message-ID: <218680.rc1120104831@nixpkgs.nixlore.dev>
In-Reply-To: <218680.rc1119992332@nixpkgs.nixlore.dev>
References: <218680@nixpkgs.nixlore.dev> <218680.rc1119992332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218680#discussion_r1120104831
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
> @@ -75,5 +76,7 @@ buildPythonPackage rec {
>      license = licenses.lgpl21Plus;
>      maintainers = with maintainers; [ emilytrau ];
>      platforms = platforms.unix;
> +    # fatal error: longintrepr.h: No such file or directory.
> +    broken = pythonAtLeast "3.11"; # At 2022-02-27

I marked this as resolved because I think that what I asked for is not really important.
