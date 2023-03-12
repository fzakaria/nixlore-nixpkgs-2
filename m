From: "felipeqq2" <felipeqq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttoolbox: init at 3.7.1
Date: Sun, 12 Mar 2023 16:27:42 +0000
Message-ID: <203480.rc1133285020@nixpkgs.nixlore.dev>
In-Reply-To: <203480.patch.eee42c636ed3@nixpkgs.nixlore.dev>
References: <203480@nixpkgs.nixlore.dev> <203480.patch.eee42c636ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203480#discussion_r1133285020
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lttoolbox/default.nix b/pkgs/applications/misc/lttoolbox/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ./autogen.sh --prefix $out
> +  '';
> +  doCheck = true;
> +  checkPhase = ''
> +    ${pkgs.python3}/bin/python3 tests/run_tests.py
> +  '';
> +
> +  meta = with lib; {

You should add license information here (in this case, [GPL v2](https://github.com/apertium/lttoolbox/blob/main/COPYING)).
