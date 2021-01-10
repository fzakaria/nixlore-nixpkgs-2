From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyiqvia: init 0.3.1
Date: Sun, 10 Jan 2021 22:44:20 +0000
Message-ID: <108680.rc554634260@nixpkgs.nixlore.dev>
In-Reply-To: <108680.patch.8acbbecaac3b@nixpkgs.nixlore.dev>
References: <108680@nixpkgs.nixlore.dev> <108680.patch.8acbbecaac3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108680#discussion_r554634260
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyiqvia/default.nix b/pkgs/development/python-modules/pyiqvia/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bachya";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1yjsbq4p040a35n8g2l0wgnv83wkjirv4rj73s2mjzn3cxf395bz";
> +  };
> +
> +  nativeBuildInputs = [ poetry ];

Please poke the upstream maintainers about moving to `poetry-core`. See #103325.
