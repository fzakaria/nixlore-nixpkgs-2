From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 25 Aug 2023 17:54:47 +0000
Message-ID: <216245.rc1305974774@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1305974774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    "shape_predictor_5_face_landmarks.dat" = fetchurl {
> +      url = "${baseurl}/shape_predictor_5_face_landmarks.dat.bz2";
> +      sha256 = "0wm4bbwnja7ik7r28pv00qrl3i1h6811zkgnjfvzv7jwpyz7ny3f";
> +    };
> +  };
> +
> +  py = python3.withPackages (p: [
> +    p.face_recognition

```suggestion
    p.face-recognition
```
this should fix eval
