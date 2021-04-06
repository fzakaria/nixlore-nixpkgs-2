From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Tue, 06 Apr 2021 14:09:43 +0000
Message-ID: <112434.rc607884232@nixpkgs.nixlore.dev>
In-Reply-To: <112434.rc607352523@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.rc607352523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r607884232
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  # Place test binaries in the right location (location is hard-coded in the tests)
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +    cp -r ${binaries} $HOME/binaries
> +  '';
> +
> +  disabledTests = [

Indeed. I guess that we have to adjust this on a regular base.
