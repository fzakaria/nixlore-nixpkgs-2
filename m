From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sympy: 1.6.2 -> 1.7.1
Date: Tue, 05 Jan 2021 19:10:05 +0000
Message-ID: <107663.rc552136167@nixpkgs.nixlore.dev>
In-Reply-To: <107663.patch.0e3874c318ec@nixpkgs.nixlore.dev>
References: <107663@nixpkgs.nixlore.dev> <107663.patch.0e3874c318ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107663#discussion_r552136167
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "sympy";
> -  version = "1.6.2";
> +  version = "1.7.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1cfadcc80506e4b793f5b088558ca1fcbeaec24cd6fc86f1fdccaa3ee1d48708";
> +    sha256 = "sha256-o96SYel1Nbg7uGB7DaLH0DEmZQ+v6isniWV7Ipwkay4=";

If the SRI hash format is not allowed, you can use this instead:
```suggestion
    sha256 = "0bkb4jf24yv5i4kjpsmg1xjjccfhqyi0syv0p0xvhdbmx5hr5pm3";
```
(converted by `nix to-base32 sha256-o96SYel1Nbg7uGB7DaLH0DEmZQ+v6isniWV7Ipwkay4=`)
