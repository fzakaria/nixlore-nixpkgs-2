From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Wed, 19 Jan 2022 15:50:11 +0000
Message-ID: <140889.rc787889295@nixpkgs.nixlore.dev>
In-Reply-To: <140889.rc787873405@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.rc787873405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r787889295
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
> @@ -22,66 +24,25 @@
> [...]
> -    # the newest version of ax-prog-cc-for-build.m4 seems to trigger
> -    # linker errors. see
> -    # https://github.com/alsa-project/alsa-firmware/issues/3 for a
> -    # related issue.
> -    ./use-older-ax-prog-cc-for-build.patch
> -
> -    # https://github.com/Singular/Singular/issues/1086
> -    (fetchpatch {

I don't think it's worth bothering removing fetchpatch from the inputs for the brief time we need no patches…
