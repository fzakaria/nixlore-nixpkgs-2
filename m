From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Tue, 25 Oct 2022 19:15:50 +0000
Message-ID: <197639.rc1004875531@nixpkgs.nixlore.dev>
In-Reply-To: <197639.patch.996098b65328@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev> <197639.patch.996098b65328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#discussion_r1004875531
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28290,6 +28290,7 @@ with pkgs;
>      };
>    };
>    gnuradio3_8 = callPackage ../applications/radio/gnuradio/wrapper.nix {
> +    inherit darwin;

Same here.
