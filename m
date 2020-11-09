From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastecdsa: init at 2.1.5
Date: Mon, 09 Nov 2020 17:12:30 +0000
Message-ID: <99194.rc519979209@nixpkgs.nixlore.dev>
In-Reply-To: <99194.rc497988529@nixpkgs.nixlore.dev>
References: <99194@nixpkgs.nixlore.dev> <99194.rc497988529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99194#discussion_r519979209
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastecdsa/default.nix b/pkgs/development/python-modules/fastecdsa/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "d0772f7fe243e8a82d33e95c542ea6cc0ef7f3cfcced7440d6defa71a35addfa";
> +  };
> +
> +  buildInputs = [ gmp ];
> +
> +  # skip tests, most of them require being online to download test vectors
> +  doCheck = false;

I rebased this on top of the current master and now it works - included in c28e12b6b552b2b3fe48f2970eb03c3d2a277828
