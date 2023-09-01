From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Fri, 01 Sep 2023 12:04:41 +0000
Message-ID: <250435.rc1312942573@nixpkgs.nixlore.dev>
In-Reply-To: <250435.patch.fd3acad64326@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.patch.fd3acad64326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1312942573
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -299,6 +299,7 @@ stdenv.mkDerivation {
>    patches = [
>      # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
>      ./modtool-newmod-permissions.patch
> +    ./fmt-10.1-compat.patch

Could you comment about this? In case you write it yourself, you should know upstream is very responsive.
