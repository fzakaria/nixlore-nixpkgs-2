From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Sat, 03 Oct 2020 05:24:45 +0000
Message-ID: <96553.rc499117986@nixpkgs.nixlore.dev>
In-Reply-To: <96553.rc498890939@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.rc498890939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r499117986
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "1kb9crfqib0npiyjk4zb63zqlzbhqm35nz8nafsvdjd71qbd2amp";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +  buildInputs = if stdenv.isDarwin then [ PCSC ] else [ pcsclite ];
> +
> +  patches = let
> +    url = pr: "https://code.videolan.org/videolan/${pname}/-/merge_requests/${pr}.patch";

Fixed.
