From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glasstty-ttf: init at 2018-08-07
Date: Sat, 24 Sep 2022 16:58:46 +0000
Message-ID: <192787.rc979274620@nixpkgs.nixlore.dev>
In-Reply-To: <192787.patch.07030cd3c586@nixpkgs.nixlore.dev>
References: <192787@nixpkgs.nixlore.dev> <192787.patch.07030cd3c586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192787#discussion_r979274620
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/glasstty-ttf/default.nix b/pkgs/data/fonts/glasstty-ttf/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    homepage = "https://github.com/svofski/glasstty";
> +    license = licenses.unlicense;
> +    platforms = platforms.all;
> +    description = "TrueType VT220 font";
> +  };
> +  src = fetchurl {
> +    url =
> +      "https://github.com/svofski/glasstty/raw/2c47ac1a0065f8b12d9732257993833d8227e3e5/Glass_TTY_VT220.ttf";

There's no readability advantage from breaking this into two lines.
