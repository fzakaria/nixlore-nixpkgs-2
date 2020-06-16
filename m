From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tpm2-tss: 2.3.2 -> 2.4.1
Date: Tue, 16 Jun 2020 11:50:28 +0000
Message-ID: <90595.rc440790109@nixpkgs.nixlore.dev>
In-Reply-To: <90595.rc440782789@nixpkgs.nixlore.dev>
References: <90595@nixpkgs.nixlore.dev> <90595.rc440782789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90595#discussion_r440790109
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -1,36 +1,30 @@
> [...]
> -      sha256 = "0ak3l588ahzv3yx1gfa4sa6p74lsffxzkr23ppznm34wvlcci86n";
> -    })
> -  ];
> -
>    nativeBuildInputs = [
>      doxygen perl pkgconfig
>      # For unit tests and integration tests.
>      ibm-sw-tpm2 iproute procps which

Works perfectly indeed. Didn't know about `checkInputs`, thanks for the hint. :+1:
