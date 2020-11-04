From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 00:43:19 +0000
Message-ID: <102675.rc517036277@nixpkgs.nixlore.dev>
In-Reply-To: <102675.rc517035024@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.rc517035024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517036277
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cPyparsing/default.nix b/pkgs/development/python-modules/cPyparsing/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "2.4.5.0.1.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1kcr8v9yx9whbdn7c7rnfg4b6bk3agpa1wblhr2y6n93r8a4bxwy";
> +  };
> +
> +  buildInputs = [ cython ];

Cython isn't, this builds some native extension that is used and propagated by coconut.
