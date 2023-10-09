From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Mon, 09 Oct 2023 16:34:10 +0000
Message-ID: <259629.rc1350533431@nixpkgs.nixlore.dev>
In-Reply-To: <259629.rc1349659524@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.rc1349659524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1350533431
X-GitHub-Login: vifino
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

I concur.

I chose the date shown by `git log`, which is author date,
but I didn't think about it.

I'll update all the packages to the current committer date.
