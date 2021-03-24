From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.incapsula-cracker-py3: init at 0.1.8.1
Date: Wed, 24 Mar 2021 09:01:08 +0000
Message-ID: <117412.rc600287091@nixpkgs.nixlore.dev>
In-Reply-To: <117412.patch.f5438fc84e22@nixpkgs.nixlore.dev>
References: <117412@nixpkgs.nixlore.dev> <117412.patch.f5438fc84e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117412#discussion_r600287091
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/incapsula-cracker-py3/default.nix b/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      sha256 = "60079f6602a3e4ef21d68e7bc99b52e378ae1d0e55135b05de01a241d71d1fe7";
> +  };
> +
> +  propagatedBuildInputs = [ beautifulsoup4 requests six ];
> +
> +  prePatch = ''
> +    substituteInPlace setup.py \
> +      --replace "bs4" "beautifulsoup4"

This was fixed upstream (https://github.com/ziplokk1/incapsula-cracker-py3/pull/25) in the meantime. But no new release was made.
