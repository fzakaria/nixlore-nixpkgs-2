From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webrtc-audio-processing: 0.3.1 -> 1.0
Date: Sun, 07 Feb 2021 16:08:00 +0000
Message-ID: <112293.rc571639854@nixpkgs.nixlore.dev>
In-Reply-To: <112293.patch.5c5a9907132e@nixpkgs.nixlore.dev>
References: <112293@nixpkgs.nixlore.dev> <112293.patch.5c5a9907132e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112293#discussion_r571639854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
> @@ -1,14 +1,17 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "webrtc-audio-processing-0.3.1";
> +  name = "webrtc-audio-processing-1.0";
>  
>    src = fetchurl {
> -    url = "https://freedesktop.org/software/pulseaudio/webrtc-audio-processing/${name}.tar.xz";
> -    sha256 = "1gsx7k77blfy171b6g3m0k0s0072v6jcawhmx1kjs9w5zlwdkzd0";
> +    url = "https://freedesktop.org/software/pulseaudio/webrtc-audio-processing/${name}.tar.gz";

```suggestion
    url = "https://freedesktop.org/software/pulseaudio/webrtc-audio-processing/${pname}-${version}.tar.gz";
```
