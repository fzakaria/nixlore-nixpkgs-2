From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.skorch: 0.14.0 -> 0.15.0
Date: Mon, 18 Sep 2023 07:01:30 +0000
Message-ID: <255709.rc1328311586@nixpkgs.nixlore.dev>
In-Reply-To: <255709.rc1328134117@nixpkgs.nixlore.dev>
References: <255709@nixpkgs.nixlore.dev> <255709.rc1328134117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255709#discussion_r1328311586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -2,28 +2,46 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +    torch
> +    scikit-learn
> +    scipy
> +    tabulate
> +    tqdm
> +  ];

> if we are going to be doing 💅 in this diff along with the upgrade, let's alphabetize

done !
