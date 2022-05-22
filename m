From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkdeveloptool-pine64: init at unstable-2021-09-04
Date: Sun, 22 May 2022 18:34:16 +0000
Message-ID: <173997.rc878909256@nixpkgs.nixlore.dev>
In-Reply-To: <173997.patch.4647a8f70a8c@nixpkgs.nixlore.dev>
References: <173997@nixpkgs.nixlore.dev> <173997.patch.4647a8f70a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173997#discussion_r878909256
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rkdeveloptool-pine64/default.nix b/pkgs/misc/rkdeveloptool-pine64/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta =
> +    let
> +      inherit (lib) maintainers;
> +    in
> +    {
> +      homepage = "https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/";
> +      description = "A tool from Rockchip to communicate with Rockusb devices (pine64 fork)";
> +      license = lib.licenses.gpl2;

Unfree? Unclear freedom? Like, I get that it's technically probably okay, but not a verified license, right?

 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/Property.hpp#L27-30

Files with license info in the repo (SPDX header here) lists it as GPL-2.0+

 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/RKBoot.cpp#L5
 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/RKComm.cpp#L5
 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/RKDevice.cpp#L5
 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/RKImage.cpp#L5
 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/RKLog.cpp#L5
 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/RKScan.cpp#L5
 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/crc.cpp#L5
 - https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/blob/cce7d2a5c4efd4e7727c440868141229354b327b/main.cpp#L5
