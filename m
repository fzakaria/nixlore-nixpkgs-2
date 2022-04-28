From: "binsky08" <binsky08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sjcl: init at 0.2.1
Date: Thu, 28 Apr 2022 19:52:32 +0000
Message-ID: <167951.rc861261119@nixpkgs.nixlore.dev>
In-Reply-To: <167951.rc856489040@nixpkgs.nixlore.dev>
References: <167951@nixpkgs.nixlore.dev> <167951.rc856489040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167951#discussion_r861261119
X-GitHub-Login: binsky08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3761ba01f9f049eaa2f67516054b7bfb2e27fe8bc7c9c630da7168fba58f0c57";
> +  };
> +
> +  propagatedBuildInputs = [ pycrypto ];
> +
> +  doCheck = false;

added with 71564e2a8a06ac1b6840608b3753f806bb730c93
