From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] home-assistant: 2022.3.8 -> 2022.4.0
Date: Wed, 06 Apr 2022 22:13:21 +0000
Message-ID: <167560.rc844464178@nixpkgs.nixlore.dev>
In-Reply-To: <167560.rc844257225@nixpkgs.nixlore.dev>
References: <167560@nixpkgs.nixlore.dev> <167560.rc844257225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167560#discussion_r844464178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
> @@ -1,33 +1,141 @@
> [...]
> -  checkInputs = [ numpy ];
> +  nativeBuildInputs = [
> +    cython
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    ffmpeg

Oh true, never mind.
