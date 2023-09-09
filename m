From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Sat, 09 Sep 2023 21:01:06 +0000
Message-ID: <254114.rc1320653529@nixpkgs.nixlore.dev>
In-Reply-To: <254114.rc1320469034@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev> <254114.rc1320469034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#discussion_r1320653529
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [
> +    setuptools
> +    pip
> +    black
> +    unidecode
> +    sphinx
> +  ];
> +

Tests have been enabled, though I had to disable three files because I haven't figured out why those tests were failing, is that okay?
