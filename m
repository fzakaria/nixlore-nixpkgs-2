From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Sat, 17 Apr 2021 14:53:00 +0000
Message-ID: <119702.rc615264313@nixpkgs.nixlore.dev>
In-Reply-To: <119702.rc615261411@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.rc615261411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r615264313
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, python
> +}:
> +
> +assert python.pkgs.pythonAtLeast "3.3";
> +
> +buildPythonPackage rec {
> +  pname = "requests-futures";
> +  version = "0.9.9-27-gf126048";

thanks, i suspected there was a better solution
