From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Wed, 27 Sep 2023 19:06:09 +0000
Message-ID: <153255.rc1339081656@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r1339081656
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    kiwisolver
> +    matplotlib
> +    pillow
> +    protobuf
> +    absl-py
> +  ];
> +
> +  meta = with lib;{

`sourceProvinance`, analogous to https://github.com/NixOS/nixpkgs/blob/e937f7ded66c4f2c3e97cbfdcd9dcc57cb648856/pkgs/development/python-modules/torch/bin.nix#L112

Also maybe consider renaming the attribute from `mediapipe` to `mediapipe-bin`, to leave room for the source build if anyone eventually decides to package it?
