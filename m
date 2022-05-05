From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sjcl: init at 0.2.1
Date: Thu, 05 May 2022 15:57:21 +0000
Message-ID: <171658.rc866069982@nixpkgs.nixlore.dev>
In-Reply-To: <171658.patch.7f5d5228a9f4@nixpkgs.nixlore.dev>
References: <171658@nixpkgs.nixlore.dev> <171658.patch.7f5d5228a9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171658#discussion_r866069982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  format = "setuptools";
> +
> +  # PyPi release is missing tests
> +  src = fetchFromGitHub {
> +    owner = "berlincode";
> +    repo = pname;
> +    # commit from: 2018-08-16

Probably better to explain here that there are not tags on git.
