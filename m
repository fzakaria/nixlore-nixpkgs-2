From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: 4.12 -> 4.13, fix build
Date: Wed, 05 Jan 2022 13:03:35 +0000
Message-ID: <153555.rc778801348@nixpkgs.nixlore.dev>
In-Reply-To: <153555.patch.579b1e4ce641@nixpkgs.nixlore.dev>
References: <153555@nixpkgs.nixlore.dev> <153555.patch.579b1e4ce641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153555#discussion_r778801348
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
> @@ -3,20 +3,20 @@
> [...]
> +    sha256 = "sha256-qopY532pNudxaqOiEA5z71TP4Ckp69fZQbK1rghS3JY=";
>    };
>  
>    materials = fetchFromGitHub {
>      owner = "Ultimaker";
>      repo = "fdm_materials";
>      rev = version;
> -    sha256 = "0ykf14j4yx4cf12qw0d4bff9ixrx96m6wxqvi83sn721y7dsd2rs";

Seems that this sha256 (`0ykf14j4yx4cf12qw0d4bff9ixrx96m6wxqvi83sn721y7dsd2rs`) is the sha256 of [4.10.0](https://github.com/Ultimaker/fdm_materials/releases/tag/4.10.0) (https://github.com/NixOS/nixpkgs/pull/150544)...
cc @Stunkymonkey
