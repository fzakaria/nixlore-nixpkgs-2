From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-scrobbler: 0.4.95 -> 0.5.0
Date: Mon, 28 Nov 2022 13:39:26 +0000
Message-ID: <203367.rc1033554130@nixpkgs.nixlore.dev>
In-Reply-To: <203367.rc1033369062@nixpkgs.nixlore.dev>
References: <203367@nixpkgs.nixlore.dev> <203367.rc1033369062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203367#discussion_r1033554130
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpris-scrobbler/default.nix b/pkgs/tools/audio/mpris-scrobbler/default.nix
> @@ -1,5 +1,7 @@
> -{ lib, stdenv
> +{ lib
> +, stdenv
>  , fetchFromGitHub
> +, fetchpatch

Yes, but that did not help much. Removed.
