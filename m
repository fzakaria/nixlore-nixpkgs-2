From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ospd: init at 21.4.3
Date: Sun, 19 Sep 2021 09:00:46 +0000
Message-ID: <137034.rc711710781@nixpkgs.nixlore.dev>
In-Reply-To: <137034.rc705090467@nixpkgs.nixlore.dev>
References: <137034@nixpkgs.nixlore.dev> <137034.rc705090467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137034#discussion_r711710781
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ospd/default.nix b/pkgs/development/python-modules/ospd/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "greenbone";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1i4nfvxgxibqmqb6jwih951960sm2zy00i1wnjfnwb6za1xkpbkp";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

In fact, this packages works with `setuptools` just fine.
