From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Sat, 03 Apr 2021 14:28:06 +0000
Message-ID: <118364.rc606670875@nixpkgs.nixlore.dev>
In-Reply-To: <118364.rc606516652@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.rc606516652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606670875
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/iodash/default.nix b/pkgs/development/libraries/iodash/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "0z5jjn4c01xvaii4w0rp0z5347j6krlwsmwh89dvyaqmb65g7s0j";
> +    fetchSubmodules = true;
> +  };
> +in
> +
> +stdenv.mkDerivation {
> +  pname = "iodash";
> +  inherit version src;

Yes, I'll make patches for all the libs.
