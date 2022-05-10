From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtkd: 3.9.0 -> 3.10.0 and add possibility to use different D compilers
Date: Tue, 10 May 2022 03:37:55 +0000
Message-ID: <143912.rc868781208@nixpkgs.nixlore.dev>
In-Reply-To: <143912.rc867996150@nixpkgs.nixlore.dev>
References: <143912@nixpkgs.nixlore.dev> <143912.rc867996150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143912#discussion_r868781208
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -1,39 +1,24 @@
> [...]
>  
>  let
>    inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
>  in stdenv.mkDerivation rec {
>    pname = "gtkd";
> -  version = "3.9.0";
> -
> -  outputs = [ "out" "dev" ];

```
error: cycle detected in build of '/nix/store/x6wh4v3hms7lnm0fm8xzxgh8y9ggi9m2-gtkd-3.10.0.drv' in the references of output 'dev' from output 'out'
```
Here's the full log:
[gtkd_761e87b336993b9fd7dd3c1bf64ac22162fad319.log](https://github.com/NixOS/nixpkgs/files/8657254/gtkd_761e87b336993b9fd7dd3c1bf64ac22162fad319.log)
