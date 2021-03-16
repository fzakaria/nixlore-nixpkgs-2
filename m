From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Tue, 16 Mar 2021 10:02:45 +0000
Message-ID: <115843.rc595020695@nixpkgs.nixlore.dev>
In-Reply-To: <115843.rc594735633@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev> <115843.rc594735633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#discussion_r595020695
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
> @@ -1,61 +1,54 @@
> [...]
> +    repo = "dateparser";
> +    rev = "v${version}";
> +    sha256 = "0i6ci14lqfsqrmaif57dyilrjbxzmbl98hps1b565gkiy1xqmjhl";
> +  };
>  
>    propagatedBuildInputs = [
>      # install_requires
>      dateutil pytz regex tzlocal

All four are imported outside of the tests.
