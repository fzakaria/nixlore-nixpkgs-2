From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.detectron2: init at 0.2.1
Date: Sun, 25 Apr 2021 09:27:16 +0000
Message-ID: <120517.rc619783294@nixpkgs.nixlore.dev>
In-Reply-To: <120517.patch.e1fa02ac1e19@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev> <120517.patch.e1fa02ac1e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517#discussion_r619783294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fvcore/default.nix b/pkgs/development/python-modules/fvcore/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0zrb1dhiqdmjs6s36a2wrk4m4hry34zdy27l7rflwzc2q093rmji";
> +  };
> +
> +  # There's an actual, proper test failure in here. Might blow up later
> +  doCheck = false;

Did you try fixing it?
