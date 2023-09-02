From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Sat, 02 Sep 2023 11:18:53 +0000
Message-ID: <250435.rc1313809213@nixpkgs.nixlore.dev>
In-Reply-To: <250435.patch.fd3acad64326@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.patch.fd3acad64326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1313809213
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -299,6 +300,11 @@ stdenv.mkDerivation {
>    patches = [
>      # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
>      ./modtool-newmod-permissions.patch
> +    (fetchpatch {

```suggestion
    # https://github.com/gnuradio/gnuradio/pull/6808
    (fetchpatch {
```
