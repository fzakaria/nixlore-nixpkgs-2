From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Sat, 02 Dec 2023 19:00:01 +0000
Message-ID: <256324.rc1412854240@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1412854240
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -34,6 +34,8 @@
>  
>  let
>    originalStdenv = stdenv;
> +in
> +let

What do you think about this? https://github.com/NixOS/nixpkgs/blob/ab3ea20adfe05a2328b4991612912ef7db67af83/pkgs/development/libraries/opencv/4.x.nix#L92-L93
