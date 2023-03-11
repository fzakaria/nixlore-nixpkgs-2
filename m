From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avrlibc: build faster, make attiny devices work
Date: Sat, 11 Mar 2023 19:32:58 +0000
Message-ID: <220442.rc1133137819@nixpkgs.nixlore.dev>
In-Reply-To: <220442.patch.b2844f89d10d@nixpkgs.nixlore.dev>
References: <220442@nixpkgs.nixlore.dev> <220442.patch.b2844f89d10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220442#discussion_r1133137819
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/avr/libc/default.nix b/pkgs/development/misc/avr/libc/default.nix
> @@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # set avr-specific CFLAGS. this is necessary to properly compile code for attiny devices,

Nit: please capitalize first word in sentences. (Incl. commit message.)
