From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Fri, 04 Feb 2022 20:21:21 +0000
Message-ID: <158157.rc799785905@nixpkgs.nixlore.dev>
In-Reply-To: <158157.patch.be83d5bb389d@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev> <158157.patch.be83d5bb389d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#discussion_r799785905
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -215,7 +225,7 @@ stdenv.mkDerivation rec {
>          # path on Darwin. See https://github.com/NixOS/nix/pull/1085
>          "plasma-external-store-tests"
>          "plasma-client-tests"
> -      ];
> +      ] ++ [ "arrow-gcsfs-test" ];

This test seems to hang forever, I don't know why.
