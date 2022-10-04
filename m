From: "brendanreis" <brendanreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exact-audio-copy: init at 1.6.0
Date: Tue, 04 Oct 2022 01:20:20 +0000
Message-ID: <194019.rc986355680@nixpkgs.nixlore.dev>
In-Reply-To: <194019.rc985230000@nixpkgs.nixlore.dev>
References: <194019@nixpkgs.nixlore.dev> <194019.rc985230000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194019#discussion_r986355680
X-GitHub-Login: brendanreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exact-audio-copy/default.nix b/pkgs/applications/audio/exact-audio-copy/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  cygwin_dll = fetchurl {
> +    url = "https://cygwin.com/snapshots/x86/cygwin1-20220301.dll.xz";
> +    sha256 = "0zxn0r5q69fhciy0mrplhxj1hxwy3sq4k1wdy6n6kyassm4zyz1x";
> +  };
> +
> +  patched_eac = stdenv.mkDerivation {
> +    name = "patched_eac";

Gotcha, updated to 1.6.0
