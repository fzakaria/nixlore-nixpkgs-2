From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Wed, 19 Jan 2022 15:34:39 +0000
Message-ID: <140889.rc787873405@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.0a6b5115f69e@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.0a6b5115f69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r787873405
X-GitHub-Login: SuperSandro2000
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

Please remove the unused fetchpatch from inputs.
