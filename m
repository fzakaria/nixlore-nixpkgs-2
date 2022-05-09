From: "binsky08" <binsky08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sjcl: init at 0.2.1
Date: Mon, 09 May 2022 14:50:43 +0000
Message-ID: <171658.rc868102074@nixpkgs.nixlore.dev>
In-Reply-To: <171658.rc866069982@nixpkgs.nixlore.dev>
References: <171658@nixpkgs.nixlore.dev> <171658.rc866069982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171658#discussion_r868102074
X-GitHub-Login: binsky08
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

done
