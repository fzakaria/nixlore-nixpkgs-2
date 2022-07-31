From: "2b" <2b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixiewps: 1.2.2 -> 1.4.2
Date: Sun, 31 Jul 2022 11:23:57 +0000
Message-ID: <182605.rc933970642@nixpkgs.nixlore.dev>
In-Reply-To: <182605.rc929606584@nixpkgs.nixlore.dev>
References: <182605@nixpkgs.nixlore.dev> <182605.rc929606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182605#discussion_r933970642
X-GitHub-Login: 2b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pixiewps/default.nix b/pkgs/tools/networking/pixiewps/default.nix
> @@ -2,18 +2,16 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pixiewps";
> -  version = "1.2.2";
> +  version = "1.4.2";
>    src = fetchFromGitHub {
> -    owner = "wiire";
> +    owner = "wiire-a";

Hello,

sorry I messed up trying to amend a commit and accidentally had this PR closed. Could you please take a look at the [new PR](https://github.com/NixOS/nixpkgs/pull/184201)?
