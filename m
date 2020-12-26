From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.3 -> 0.10.1
Date: Sat, 26 Dec 2020 19:48:10 +0000
Message-ID: <107643.rc549025179@nixpkgs.nixlore.dev>
In-Reply-To: <107643.patch.7a27de1418a0@nixpkgs.nixlore.dev>
References: <107643@nixpkgs.nixlore.dev> <107643.patch.7a27de1418a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107643#discussion_r549025179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmesode/default.nix b/pkgs/development/libraries/libmesode/default.nix
> @@ -2,23 +2,15 @@
> [...]
>      repo = "libmesode";
>      rev = version;
> -    sha256 = "0xzfg1xx88cn36352nnjlb1p7xyw32yqkhjzq10px88iaaqz1vv0";
> +    sha256 = "1bxnkhrypgv41qyy1n545kcggmlw1hvxnhwihijhhcf2pxd2s654";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
