From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethogs: 0.8.6 -> 0.8.7
Date: Tue, 05 Apr 2022 14:32:56 +0000
Message-ID: <167199.rc842860848@nixpkgs.nixlore.dev>
In-Reply-To: <167199.patch.70a7b962c7ab@nixpkgs.nixlore.dev>
References: <167199@nixpkgs.nixlore.dev> <167199.patch.70a7b962c7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167199#discussion_r842860848
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nethogs/default.nix b/pkgs/tools/networking/nethogs/default.nix
> @@ -2,25 +2,15 @@
> [...]
> -    sha256 = "0sn1sdp86akwlm4r1vmkxjjl50c0xaisk91bbz57z7kcsaphxna9";
> +    sha256 = "sha256-aKXM+4CzYH+Lx6gAvmSwggUlyABGpN+duBQk6TZvUIM=";
>    };
>  
> -  patches = [
> -    # Pull upstream patch for ncurses-6.3 support:
> -    #  https://github.com/raboof/nethogs/pull/210
> -    (fetchpatch {

you could remove `fetchpatch` from the inputs, if you want to, because it's no unused
