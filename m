From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pure-python-adb,adb-shell,androidtv}: init
Date: Tue, 22 Sep 2020 12:53:18 +0000
Message-ID: <98452.rc492708275@nixpkgs.nixlore.dev>
In-Reply-To: <98452.rc492704073@nixpkgs.nixlore.dev>
References: <98452@nixpkgs.nixlore.dev> <98452.rc492704073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98452#discussion_r492708275
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-shell/default.nix b/pkgs/development/python-modules/adb-shell/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # Tests aren't included in pypi package
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "A Python implementation of ADB with shell and FileSync functionality.";
> +    homepage = "https://github.com/JeffLIrion/adb_shell";
> +    license = licenses.asl20;

If you are not already listed as a maintainer, add yourself in a separate commit. Then reference yourself in the commit that adds the new package.
