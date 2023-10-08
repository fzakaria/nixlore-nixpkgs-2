From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 08 Oct 2023 21:28:28 +0000
Message-ID: <259629.rc1349779544@nixpkgs.nixlore.dev>
In-Reply-To: <259629.rc1349659524@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.rc1349659524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1349779544
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
> @@ -19,16 +20,17 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libsigrok";
> -  version = "0.5.2";
> +  version = "nightly-2023-10-05";

IMHO, committer date makes most sense.
