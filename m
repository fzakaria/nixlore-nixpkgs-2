From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.opensfm: refactor after upstreaming cmake patch
Date: Fri, 11 Mar 2022 17:41:59 +0000
Message-ID: <163584.rc824936308@nixpkgs.nixlore.dev>
In-Reply-To: <163584.rc824903917@nixpkgs.nixlore.dev>
References: <163584@nixpkgs.nixlore.dev> <163584.rc824903917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163584#discussion_r824936308
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -44,19 +44,15 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "mapillary";
>      repo = pname;
> -    rev = "79aa4bdd8bd08dc0cd9e3086d170cedb29ac9760";
> -    sha256 = "sha256-dHBrkYwLA1OUxUSoe7DysyeEm9Yy70tIJvAsXivdjrM=";
> +    rev = "536b6e1414c8a93f0815dbae85d03749daaa5432";
> +    sha256 = "sha256-Nfl20dFF2PKOkIvHbRxu1naU+qhz4whLXJvX5c5Wnwo=";

Is this the preferred way? I've been putting it like this because this is how nix prints it, and because it's what seemed to be prevalent in the derivations I saw. I'm OK switching if there's a reference I can send the next reviewer to as a justification :)
