From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: skip dynamic linker for static binaries
Date: Mon, 14 Dec 2020 15:50:03 +0000
Message-ID: <106908.rc542491625@nixpkgs.nixlore.dev>
In-Reply-To: <106908.patch.ccfd26ef14ea@nixpkgs.nixlore.dev>
References: <106908@nixpkgs.nixlore.dev> <106908.patch.ccfd26ef14ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106908#discussion_r542491625
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -28,6 +30,16 @@ in stdenv.mkDerivation {
>        ./core-foundation-check
>      ''}
>  
> +    printf "checking whether compiler builds valid static C binaries... " >&2

@LnL7 do I need to disable this on darwin?
