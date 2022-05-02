From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetagger: 22.3.1 -> 22.4.2
Date: Mon, 02 May 2022 14:23:37 +0000
Message-ID: <171260.rc862890455@nixpkgs.nixlore.dev>
In-Reply-To: <171260.patch.d9b419dd0d5c@nixpkgs.nixlore.dev>
References: <171260@nixpkgs.nixlore.dev> <171260.patch.d9b419dd0d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171260#discussion_r862890455
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "22.4.2";
>  
>    src = fetchFromGitHub {
>      owner = "almarklein";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-pHogDjqXuoQp5afSnPvMPaKoBtPE6u3kMi87SzY5yoU=";
> +    rev = "refs/tags/v${version}";

I guess that is not necessary, is it?
