From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libAfterImage: fix compatibility with giflib 5
Date: Sun, 04 Sep 2022 13:54:39 +0000
Message-ID: <189675.rc962318305@nixpkgs.nixlore.dev>
In-Reply-To: <189675.rc962314856@nixpkgs.nixlore.dev>
References: <189675@nixpkgs.nixlore.dev> <189675.rc962314856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189675#discussion_r962318305
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libAfterImage/default.nix b/pkgs/development/libraries/libAfterImage/default.nix
> @@ -54,6 +54,13 @@ stdenv.mkDerivation {
>        # workaround '-p0' patchflags below.
>        stripLen = 1;
>      })
> +
> +    # fix https://github.com/root-project/root/issues/10990

let's let upstream track the development issues such as PRs
