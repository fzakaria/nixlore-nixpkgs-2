From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Mon, 15 Mar 2021 22:49:36 +0000
Message-ID: <115843.rc594735633@nixpkgs.nixlore.dev>
In-Reply-To: <115843.patch.798a02e46ab6@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev> <115843.patch.798a02e46ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#discussion_r594735633
X-GitHub-Login: SuperSandro2000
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

Are they supposed to be not under nativeBuildInputs?
