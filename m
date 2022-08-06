From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcoro: 0.4.0 -> 0.6.0
Date: Sat, 06 Aug 2022 12:31:23 +0000
Message-ID: <185191.rc939523543@nixpkgs.nixlore.dev>
In-Reply-To: <185191.rc939033533@nixpkgs.nixlore.dev>
References: <185191@nixpkgs.nixlore.dev> <185191.rc939033533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185191#discussion_r939523543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qcoro/default.nix b/pkgs/development/libraries/qcoro/default.nix
> @@ -2,29 +2,33 @@
> [...]
> +    sha256 = "sha256-6kRWBzspwsO0Q6/8gQUr69DJjmkPa3lWrKTmSgVn6V4=";
>    };
>  
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [
>      cmake
> +    gcc11

qt5 now works with stdenv.mkDerivation and should be used all the time. I am not sure if it works with gcc11Stdenv. Can you please try it?
