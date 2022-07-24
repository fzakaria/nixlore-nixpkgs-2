From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tere: init at 1.1.0
Date: Sun, 24 Jul 2022 03:53:43 +0000
Message-ID: <182654.rc928191656@nixpkgs.nixlore.dev>
In-Reply-To: <182654.patch.bf182e4decd7@nixpkgs.nixlore.dev>
References: <182654@nixpkgs.nixlore.dev> <182654.patch.bf182e4decd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182654#discussion_r928191656
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +  tereSrc = fetchFromGitHub {
> +    owner = "mgunyho";
> +    repo = commonMeta.name;
> +    rev = "v${commonMeta.version}";
> +    sha256 = "BD7onBkFyo/JAw/neqL9N9nBYSxoMrmaG6egeznV9Xs=";
> +  };
> +in

These are basically useless since you only use them once in the `in` block anyways ?

It's definitely cleaner to just remove these and inline
