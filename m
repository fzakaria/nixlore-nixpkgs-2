From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.validict: init at 0.5.1
Date: Tue, 10 May 2022 22:59:34 +0000
Message-ID: <171558.rc869739858@nixpkgs.nixlore.dev>
In-Reply-To: <171558.rc868051125@nixpkgs.nixlore.dev>
References: <171558@nixpkgs.nixlore.dev> <171558.rc868051125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171558#discussion_r869739858
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/validobj/default.nix b/pkgs/development/python-modules/validobj/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  # tests are missing from the PyPi tarball
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "430b0b56931a2cebdb857a9fe9da2467c06a3b4db37b728e7f1a8706e8887705";
> +  };
> +
> +  buildInputs = [ flit ];

Okay. My bad
