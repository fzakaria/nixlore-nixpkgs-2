From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 12:38:26 +0000
Message-ID: <216245.rc1130969380@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1130692258@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1130692258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130969380
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/sources.nix b/pkgs/applications/system/howdy/sources.nix
> @@ -0,0 +1,32 @@
> +{ fetchurl
> +, fetchFromGitHub
> +, python3
> +, ...
> +}: {
> +  data = {
> +    "dlib_face_recognition_resnet_model_v1.dat" = fetchurl {
> +      url = "https://github.com/davisking/dlib-models/raw/master/dlib_face_recognition_resnet_model_v1.dat.bz2";

Sure, I will pin them.
