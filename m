From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: add readline, fix man build, refactor fetch
Date: Tue, 06 Apr 2021 12:19:16 +0000
Message-ID: <118256.rc607797215@nixpkgs.nixlore.dev>
In-Reply-To: <118256.rc605739677@nixpkgs.nixlore.dev>
References: <118256@nixpkgs.nixlore.dev> <118256.rc605739677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118256#discussion_r607797215
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/fvwm/default.nix b/pkgs/applications/window-managers/fvwm/default.nix
> @@ -1,28 +1,46 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/fvwmorg/fvwm/releases/download/${version}/${pname}-${version}.tar.gz";
> -    sha256 = "1bliqcnap7vb3m2rn8wvxyfhbf35h9x34s41fl4301yhrkrlrihv";
> +  src = fetchFromGitHub {
> +    owner = "fvwmorg";
> +    repo = "fvwm";
> +    rev = "2.6.9";

Done.
