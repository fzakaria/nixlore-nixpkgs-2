From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ouch: init at 0.1.5
Date: Fri, 30 Jul 2021 11:34:07 +0000
Message-ID: <131538.rc679856378@nixpkgs.nixlore.dev>
In-Reply-To: <131538.rc678989721@nixpkgs.nixlore.dev>
References: <131538@nixpkgs.nixlore.dev> <131538.rc678989721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131538#discussion_r679856378
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/ouch/default.nix b/pkgs/tools/compression/ouch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "00ah8hgrppa61jhwb74zl5b509q0yp2pp27w9frm814iqx70qn38";
> +  };
> +
> +  cargoPatches = [
> +    # a patch file to add Cargo.lock in the source code
> +    # https://github.com/vrmiguel/ouch/pull/46
> +    ./add-Cargo.lock.patch
> +  ];

@SuperSandro2000 Based on our discussion in Matrix, I have updated this to use `cargoPatches` now as `cargoLock` doesn't seem to work currently. The CI seems to pass too. Thanks for all the help!
