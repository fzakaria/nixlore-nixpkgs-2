From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Thu, 18 May 2023 21:18:15 +0000
Message-ID: <231548.rc1198316215@nixpkgs.nixlore.dev>
In-Reply-To: <231548.patch.6c5049e54ae5@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.patch.6c5049e54ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1198316215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes-loop/default.nix b/pkgs/development/python-modules/qcodes-loop/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  propagatedBuildInputs = [
> +    qcodes
> +    h5py
> +    lazy-loader
> +    matplotlib
> +    numpy
> +    pandas
> +    versioningit

Is this a runtime dependency? We don't have a git directory so it could be none functional
