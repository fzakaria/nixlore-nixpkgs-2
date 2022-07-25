From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-07-21
Date: Mon, 25 Jul 2022 16:17:53 +0000
Message-ID: <182386.rc929068404@nixpkgs.nixlore.dev>
In-Reply-To: <182386.rc929065721@nixpkgs.nixlore.dev>
References: <182386@nixpkgs.nixlore.dev> <182386.rc929065721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182386#discussion_r929068404
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -21,7 +22,16 @@
> [...]
> +  pymongo3 = pymongo.overridePythonAttrs(old: rec {
> +    version = "3.12.3";
> +    src = fetchPypi {
> +      pname = "pymongo";
> +      inherit version;
> +      sha256 = "sha256-ConK3ABipeU2ZN3gQ/bAlxcrjBxfAJRJAJUoL/mZWl8=";
> +    };
> +  });

It is not, and it doesn't look like anything in nixpkgs uses both pysaml2 and pymongo at the same time.
