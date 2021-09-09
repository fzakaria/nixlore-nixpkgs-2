From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ospd: init at 21.4.3
Date: Thu, 09 Sep 2021 08:07:30 +0000
Message-ID: <137034.rc705090467@nixpkgs.nixlore.dev>
In-Reply-To: <137034.patch.a29f45eeb001@nixpkgs.nixlore.dev>
References: <137034@nixpkgs.nixlore.dev> <137034.patch.a29f45eeb001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137034#discussion_r705090467
X-GitHub-Login: SuperSandro2000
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

Why not poetry-core?
