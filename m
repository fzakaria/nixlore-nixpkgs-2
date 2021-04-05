From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Mon, 05 Apr 2021 21:44:27 +0000
Message-ID: <112434.rc607352523@nixpkgs.nixlore.dev>
In-Reply-To: <112434.patch.57542662e9f1@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.patch.57542662e9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r607352523
X-GitHub-Login: Pamplemousse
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

That might just be specific to the version you are testing...
