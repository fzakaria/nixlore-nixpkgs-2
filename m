From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.sphinx-book-theme: Mark as broken
Date: Sat, 20 Aug 2022 23:22:27 +0000
Message-ID: <187401.rc950755129@nixpkgs.nixlore.dev>
In-Reply-To: <187401.patch.34b445ad3099@nixpkgs.nixlore.dev>
References: <187401@nixpkgs.nixlore.dev> <187401.patch.34b445ad3099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187401#discussion_r950755129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-book-theme/default.nix b/pkgs/development/python-modules/sphinx-book-theme/default.nix
> @@ -23,6 +23,9 @@ buildPythonPackage rec {
>      sha256 = "9685959dbbb492af005165ef1b9229fdd5d5431580ac181578beae3b4d012d91";
>    };
>  
> +  postPatch = ''
> +  '';
> +

What is this?
