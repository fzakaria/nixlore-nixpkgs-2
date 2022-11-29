From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Tue, 29 Nov 2022 14:21:46 +0000
Message-ID: <203417.rc1034816892@nixpkgs.nixlore.dev>
In-Reply-To: <203417.rc1034123443@nixpkgs.nixlore.dev>
References: <203417@nixpkgs.nixlore.dev> <203417.rc1034123443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417#discussion_r1034816892
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/prefetcher.sh b/pkgs/development/python-modules/tensorflow/prefetcher.sh
> @@ -1,6 +1,6 @@
>  #!/usr/bin/env bash
>  
> -version="2.9.1"
> +version="2.9.3"

@veprbl Nevermind, these are for the binary build of tensorflow which is unrelated to the source build we are trying to fix here.
