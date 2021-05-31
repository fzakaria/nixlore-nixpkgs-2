From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lightworks: 14.0.0 -> 2021.2
Date: Mon, 31 May 2021 21:53:53 +0000
Message-ID: <121663.rc642686987@nixpkgs.nixlore.dev>
In-Reply-To: <121663.rc639627595@nixpkgs.nixlore.dev>
References: <121663@nixpkgs.nixlore.dev> <121663.rc639627595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121663#discussion_r642686987
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lightworks/default.nix b/pkgs/applications/video/lightworks/default.nix
> @@ -11,22 +11,25 @@ let
> [...]
>      pname = "lightworks";
>  
>      src =
>        if stdenv.hostPlatform.system == "x86_64-linux" then
>          fetchurl {
> -          url = "http://downloads.lwks.com/v14/lwks-14.0.0-amd64.deb";
> -          sha256 = "66eb9f9678d979db76199f1c99a71df0ddc017bb47dfda976b508849ab305033";
> +          url = "https://cdn.lwks.com/releases/2021.2.1/lightworks_2021.2_r128456.deb";

Done
