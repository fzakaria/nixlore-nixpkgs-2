From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] melody: init at 2.2.1
Date: Mon, 14 Sep 2020 20:49:28 +0000
Message-ID: <97995.rc488211325@nixpkgs.nixlore.dev>
In-Reply-To: <97995.patch.4392f533e673@nixpkgs.nixlore.dev>
References: <97995@nixpkgs.nixlore.dev> <97995.patch.4392f533e673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97995#discussion_r488211325
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/melody/default.nix b/pkgs/applications/audio/melody/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "melody";
> +  version = "2.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "artemanufrij";
> +    repo = "playmymusic";
> +    rev = "bba5fe74134ad7533c41044d8ce41f1a8f69b3b0";

Use a tagged release if possible
```suggestion
    rev = "2.2.1";
```
If not using a tagged release, a reason should be given, and the version above should be changed to something like ``version = "unstable-2020-09-14"`` (where the date is the date of the commit).
