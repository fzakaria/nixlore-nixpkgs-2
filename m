From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.energyflow: init at 1.3.2
Date: Sun, 25 Sep 2022 12:43:29 +0000
Message-ID: <192781.rc979402268@nixpkgs.nixlore.dev>
In-Reply-To: <192781.patch.4d213f68566c@nixpkgs.nixlore.dev>
References: <192781@nixpkgs.nixlore.dev> <192781.patch.4d213f68566c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192781#discussion_r979402268
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/energyflow/default.nix b/pkgs/development/python-modules/energyflow/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  propagatedBuildInputs = [
> +    h5py
> +    numpy
> +    six
> +    wasserstein
> +  ];
> +
> +  doCheck = false; # no tests in the PyPi tarball

Then let's fetch the source from Git. https://github.com/pkomiske/EnergyFlow
