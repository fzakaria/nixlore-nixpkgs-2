From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: fix gstreamer for 32 bit
Date: Sun, 25 Dec 2022 18:43:22 +0000
Message-ID: <207687.rc1056986654@nixpkgs.nixlore.dev>
In-Reply-To: <207687.patch.045320402e04@nixpkgs.nixlore.dev>
References: <207687@nixpkgs.nixlore.dev> <207687.patch.045320402e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207687#discussion_r1056986654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
> @@ -2,7 +2,7 @@
>  , buildFHSUserEnvBubblewrap
>  , symlinkJoin
>  , bottles-unwrapped
> -, gst_all_1
> +, pkgs

```suggestion
, gst_all_1
, pkgsi686Linux
```
