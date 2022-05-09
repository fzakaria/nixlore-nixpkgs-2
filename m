From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.validict: init at 0.5.1
Date: Mon, 09 May 2022 14:16:35 +0000
Message-ID: <171558.rc868065313@nixpkgs.nixlore.dev>
In-Reply-To: <171558.rc868051125@nixpkgs.nixlore.dev>
References: <171558@nixpkgs.nixlore.dev> <171558.rc868051125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171558#discussion_r868065313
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

I assume that is not needed in runtime
https://github.com/Zaharid/validobj/blob/d118641ce6ff6ff0559752960ec9fa98430a2884/pyproject.toml#L1-L3
