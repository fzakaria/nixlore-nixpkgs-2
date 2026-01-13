From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:58:33 +0000
Message-ID: <216245.rc2686311887@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681312136@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681312136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686311887
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +        url = "${baseurl}/mmod_human_face_detector.dat.bz2";
> +        hash = "sha256-256eQPCSwRjV6z5kOTWyFoOBcHk1WVFVQcVqK1DZ/IQ=";
> +      };
> +      "shape_predictor_5_face_landmarks.dat" = fetchurl {
> +        url = "${baseurl}/shape_predictor_5_face_landmarks.dat.bz2";
> +        hash = "sha256-bnh7vr9cnv23k/bNHwIyMMRBMwZgXyTymfEoaflapHI=";
> +      };
> +    };

> This works nicely. Do you want me to move the passthru block anywhere else in the file?

I commented on your `passthru` implementation in the next review.
