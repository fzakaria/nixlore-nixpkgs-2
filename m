From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 00:38:34 +0000
Message-ID: <102675.rc517035024@nixpkgs.nixlore.dev>
In-Reply-To: <102675.r522970194@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.r522970194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517035024
X-GitHub-Login: SuperSandro2000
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

Is this required at runtime? If so use propagatedBuildInputs.
