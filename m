From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cnvkit: 0.9.7 -> 0.9.9, skip broken test
Date: Sun, 29 May 2022 23:13:18 +0000
Message-ID: <175357.rc884336908@nixpkgs.nixlore.dev>
In-Reply-To: <175357.rc884336186@nixpkgs.nixlore.dev>
References: <175357@nixpkgs.nixlore.dev> <175357.rc884336186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175357#discussion_r884336908
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
> @@ -21,22 +21,23 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "022zplgqil5l76vri647cyjx427vnbg5r2gw6lw712d2janvdjm7";
> +    sha256 = "1q4l7jhr1k135an3n9aa9wsid5lk6fwxb0hcldrr6v6y76zi4gj1";
>    };
>  
> -  patches = [
> -    # Fix: AttributeError: module 'pandas.io.common' has no attribute 'EmptyDataError'
> -    (fetchpatch {

MB, shouldn't have missed that.
