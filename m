From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zulip:_5.9.3_=E2=86=92_5.9.4?=
Date: Sat, 07 Jan 2023 19:50:43 +0000
Message-ID: <209121.rc1064040484@nixpkgs.nixlore.dev>
In-Reply-To: <209121.patch.60629d5a6eae@nixpkgs.nixlore.dev>
References: <209121@nixpkgs.nixlore.dev> <209121.patch.60629d5a6eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209121#discussion_r1064040484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zulip/default.nix b/pkgs/applications/networking/instant-messengers/zulip/default.nix
> @@ -5,12 +5,12 @@
>  
>  let
>    pname = "zulip";
> -  version = "5.9.3";
> +  version = "5.9.4";
>    name = "${pname}-${version}";

name is no longer required because appimageContents now takes pname + version.
