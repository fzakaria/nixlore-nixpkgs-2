From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.PyGithub: 1.54.1 -> 1.55
Date: Tue, 27 Apr 2021 11:44:39 +0000
Message-ID: <120847.rc621129255@nixpkgs.nixlore.dev>
In-Reply-To: <120847.patch.b95fc9871867@nixpkgs.nixlore.dev>
References: <120847@nixpkgs.nixlore.dev> <120847.patch.b95fc9871867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120847#discussion_r621129255
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyGithub/default.nix b/pkgs/development/python-modules/pyGithub/default.nix
> @@ -3,36 +3,41 @@
> [...]
>  
>    meta = with lib; {
> +    description = "Python library to access the GitHub API v3";
>      homepage = "https://github.com/PyGithub/PyGithub";
> -    description = "A Python (2 and 3) library to access the GitHub API v3";
>      platforms = platforms.all;
> -    license = licenses.gpl3;
> +    license = licenses.lgpl3Plus;

Can you tell how you found this out?
