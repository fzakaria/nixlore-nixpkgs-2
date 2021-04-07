From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: 2.2.0 -> 2.3.0
Date: Wed, 07 Apr 2021 08:25:35 +0000
Message-ID: <118716.c814713963@nixpkgs.nixlore.dev>
In-Reply-To: <118716@nixpkgs.nixlore.dev>
References: <118716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118716#issuecomment-814713963
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -    rev = "v" + lib.versions.majorMinor version;
> +    rev = "v${lib.versions.majorMinor version}";

Matter of taste. I prefer the former.

>   /bin/sh should be available and a symlink to bash.

Yes, but it's impure, so we might as well fix up path.

>   gpl2Only or gpl2Plus?

Good catch. Turns out it's now gpl3Only.
