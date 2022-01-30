From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasview: 4.2.0 -> 5.0.4
Date: Sun, 30 Jan 2022 03:03:14 +0000
Message-ID: <157218.rc795118939@nixpkgs.nixlore.dev>
In-Reply-To: <157218.rc795104239@nixpkgs.nixlore.dev>
References: <157218@nixpkgs.nixlore.dev> <157218.rc795104239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157218#discussion_r795118939
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -1,70 +1,59 @@
> [...]
> -  checkPhase = ''
> -    # fix the following error:
> -    # imported module 'sas.sascalc.data_util.uncertainty' has this __file__ attribute:
> -    #   /build/source/build/lib.linux-x86_64-2.7/sas/sascalc/data_util/uncertainty.py
> -    # which is not the same as the test file we want to collect:
> -    #   /build/source/dist/tmpbuild/sasview/sas/sascalc/data_util/uncertainty.py
> -    rm -r dist/tmpbuild
> +  doCheck = false; # TODO remove

No. I knew I would forget and that's why I added the comment :D
