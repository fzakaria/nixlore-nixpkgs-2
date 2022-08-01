From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.adafruit-nrfutil: init at 0.5.3.post17
Date: Mon, 01 Aug 2022 09:53:59 +0000
Message-ID: <178558.rc934349069@nixpkgs.nixlore.dev>
In-Reply-To: <178558.rc927700248@nixpkgs.nixlore.dev>
References: <178558@nixpkgs.nixlore.dev> <178558.rc927700248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178558#discussion_r934349069
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-nrfutil/default.nix b/pkgs/development/python-modules/adafruit-nrfutil/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "adafruit";
> +    repo = "Adafruit_nRF52_nrfutil";
> +    rev = "1361059009ff6a24d63b37eb3a4b28127837ead2";

Fair point. I adjusted the code to download the PR.
