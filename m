From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.holidays: fix build by adding korean-lunar-calendar dependency
Date: Mon, 14 Sep 2020 19:32:16 +0000
Message-ID: <97845.rc488171864@nixpkgs.nixlore.dev>
In-Reply-To: <97845.rc488120081@nixpkgs.nixlore.dev>
References: <97845@nixpkgs.nixlore.dev> <97845.rc488120081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97845#discussion_r488171864
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/korean-lunar-calendar/default.nix b/pkgs/development/python-modules/korean-lunar-calendar/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "korean_lunar_calendar";
> +    sha256 = "0p97r21298ipgvsqh978aq2n6cvybzp8bskcvj15mm1f76qm9khj";
> +  };
> +
> +  # no real tests

It just finds zero tests. I'd like to think though that if left "enabled", when the package does gain tests it would spring into action and either work or nudge someone to get them working.
