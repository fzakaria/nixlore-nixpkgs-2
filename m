From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: 2.1.9 -> 2.3.15
Date: Thu, 18 Feb 2021 07:32:45 +0000
Message-ID: <113314.rc578188781@nixpkgs.nixlore.dev>
In-Reply-To: <113314.rc578074312@nixpkgs.nixlore.dev>
References: <113314@nixpkgs.nixlore.dev> <113314.rc578074312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113314#discussion_r578188781
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -65,32 +70,35 @@ let
> [...]
>    inherit version;
> -  name = "natron-${version}";
> +  pname = "natron";
> 
> -  src = fetchurl {
> -    url = "https://github.com/MrKepzie/Natron/releases/download/${version}/Natron-${version}.tar.xz";
> -    sha256 = "1wdc0zqriw2jhlrhzs6af3kagrv22cm086ffnbr1x43mgc9hfhjp";
> +  src = fetchgit {

I can't. I need submodules to be downloaded as well.
