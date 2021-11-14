From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Sun, 14 Nov 2021 23:41:24 +0000
Message-ID: <145752.rc748932979@nixpkgs.nixlore.dev>
In-Reply-To: <145752.rc748919583@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev> <145752.rc748919583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#discussion_r748932979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -12,6 +12,11 @@ buildPythonPackage rec {
>      sha256 = "069i9qnfanp7dn8df1vspnqb0flvsszzn22v00vj08nzlnd061yd";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "typed_ast >= 1.4.0, < 1.5.0" "typed_ast >= 1.4.0, < 2"

I am working on the mypy update. I should be able to be done tomorrow.
