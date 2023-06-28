From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mplhep: init at 0.3.28
Date: Wed, 28 Jun 2023 13:40:06 +0000
Message-ID: <240218.rc1245228939@nixpkgs.nixlore.dev>
In-Reply-To: <240218.rc1244693020@nixpkgs.nixlore.dev>
References: <240218@nixpkgs.nixlore.dev> <240218.rc1244693020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240218#discussion_r1245228939
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplhep/default.nix b/pkgs/development/python-modules/mplhep/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "test_uproot_versions"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "mplhep"
> +  ];
> +
> +  meta = with lib; {

There is no maintained changelog
