From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Tue, 10 Jan 2023 23:17:58 +0000
Message-ID: <208747.rc1066436385@nixpkgs.nixlore.dev>
In-Reply-To: <208747.rc1064207990@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev> <208747.rc1064207990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#discussion_r1066436385
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -402,6 +402,139 @@ rec {
> [...]
> +        else if isBool x then
> +          bool ind x
> +        else if isInt x then
> +          num ind x
> +        else if isFloat x then
> +          num ind x
> +        else if isString x then
> +          if isNumber x then

That's not to say that a `formats.libconfig.mkOctal` wouldn't be nice to have.
