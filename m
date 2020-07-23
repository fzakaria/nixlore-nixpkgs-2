From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_drone:_1.6.5_=E2=86=92_1.9.0?=
Date: Thu, 23 Jul 2020 06:38:42 +0000
Message-ID: <93681.rc459241605@nixpkgs.nixlore.dev>
In-Reply-To: <93681.patch.fcb67219eaab@nixpkgs.nixlore.dev>
References: <93681@nixpkgs.nixlore.dev> <93681.patch.fcb67219eaab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93681#discussion_r459241605
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    name = "drone.io-${version}";
> -  version = "1.6.5";
> +  version = "1.9.0";

The sha256 in the src attribute and probably the vendorSha256 need to be updated as well.
