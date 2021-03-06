From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.ge25519: init at 0.2.0
Date: Sat, 06 Mar 2021 20:49:37 +0000
Message-ID: <114980.rc588929507@nixpkgs.nixlore.dev>
In-Reply-To: <114980.rc586445320@nixpkgs.nixlore.dev>
References: <114980@nixpkgs.nixlore.dev> <114980.rc586445320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114980#discussion_r588929507
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parts/default.nix b/pkgs/development/python-modules/parts/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ym238hxwsw15ivvf6gzmkmla08b9hwhdyc3v6rs55wga9j3a4db";
> +  };
> +
> +  # There are no tests at the moment only the requirement in tests_require
> +  postPatch = ''
> +    sed -i "/tests_require=["nose"],/d" setup.py

I will leave `nose` alone.
