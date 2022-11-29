From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Tue, 29 Nov 2022 17:08:04 +0000
Message-ID: <203417.rc1035032699@nixpkgs.nixlore.dev>
In-Reply-To: <203417.rc1034996904@nixpkgs.nixlore.dev>
References: <203417@nixpkgs.nixlore.dev> <203417.rc1034996904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417#discussion_r1035032699
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -308,6 +310,7 @@ let
>      postPatch = ''
>        # bazel 3.3 should work just as well as bazel 3.1
>        rm -f .bazelversion
> +      patchShebangs .

Lots. Around 30 or more if I remember correctly.
