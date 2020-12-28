From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.astropy: unbreak
Date: Mon, 28 Dec 2020 01:28:00 +0000
Message-ID: <107770.rc549186719@nixpkgs.nixlore.dev>
In-Reply-To: <107770.patch.182945f2851d@nixpkgs.nixlore.dev>
References: <107770@nixpkgs.nixlore.dev> <107770.patch.182945f2851d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107770#discussion_r549186719
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyerfa/default.nix b/pkgs/development/python-modules/pyerfa/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "09i2qcsvxd3q04a5yaf6fwzg79paaslpksinan9d8smj7viql15i";
> +  };
> +
> +  nativeBuildInputs = [ packaging ];
> +  buildInputs = [ liberfa numpy ];

python packages should should be move to propagatedBuildInputs
