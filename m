From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fceux: 2.5.0 -> 2.6.0
Date: Sat, 15 Jan 2022 18:49:53 +0000
Message-ID: <155090.rc785341502@nixpkgs.nixlore.dev>
In-Reply-To: <155090.rc785334934@nixpkgs.nixlore.dev>
References: <155090@nixpkgs.nixlore.dev> <155090.rc785334934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155090#discussion_r785341502
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/fceux/default.nix b/pkgs/misc/emulators/fceux/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fceux";
> -  version = "2.5.0";
> +  version = "2.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "TASVideos";

I changed it to `TASEmulators`. They seem to have split emulator related projects into a separate organisation. Thanks for noticing that!
