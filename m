From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Tue, 11 Jul 2023 09:27:20 +0000
Message-ID: <241537.rc1259468509@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1257391134@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1257391134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1259468509
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +, scikit-learn
> +, scipy
> +, serverfiles
> +, xlrd
> +, xlsxwriter
> +}:
> +
> +buildPythonPackage rec {

I'm not sure what this log is, but this part of the manual may be helpful.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function
