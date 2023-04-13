From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.mediapipe: init at 0.9.2.1
Date: Thu, 13 Apr 2023 12:39:07 +0000
Message-ID: <225901.rc1165462666@nixpkgs.nixlore.dev>
In-Reply-To: <225901.patch.a6255246bef2@nixpkgs.nixlore.dev>
References: <225901@nixpkgs.nixlore.dev> <225901.patch.a6255246bef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225901#discussion_r1165462666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  format = "wheel";
> +
> +  poseHeavy = fetchurl {
> +    url = "https://storage.googleapis.com/mediapipe-assets/pose_landmark_heavy.tflite";
> +    sha256 = "WeQtcbzUTL26vEGfD/dmhllf0mVBlWa9QAnvcD6o4f4=";
> +  };
> +
> +  src =

Please take a look at https://github.com/NixOS/nixpkgs/blob/c58e6fbf258df1572b535ac1868ec42faf7675dd/pkgs/development/python-modules/home-assistant-chip-core/default.nix#L32-L51 to make this work with multiple python versions and system
