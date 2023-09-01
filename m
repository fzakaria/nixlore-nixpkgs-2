From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Fri, 01 Sep 2023 14:54:10 +0000
Message-ID: <250435.rc1313144116@nixpkgs.nixlore.dev>
In-Reply-To: <250435.rc1312942573@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.rc1312942573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1313144116
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -299,6 +299,7 @@ stdenv.mkDerivation {
>    patches = [
>      # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
>      ./modtool-newmod-permissions.patch
> +    ./fmt-10.1-compat.patch

Haha, I actually fixed this upstream already: https://github.com/gnuradio/gnuradio/pull/6808

I haven't checked if the patch on main applies cleanly, will switch if it does.
