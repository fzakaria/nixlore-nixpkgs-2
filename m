From: "bmwalters" <bmwalters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minipro: init at 0.5
Date: Tue, 11 May 2021 23:55:09 +0000
Message-ID: <121766.rc630612853@nixpkgs.nixlore.dev>
In-Reply-To: <121766.rc626906125@nixpkgs.nixlore.dev>
References: <121766@nixpkgs.nixlore.dev> <121766.rc626906125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121766#discussion_r630612853
X-GitHub-Login: bmwalters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/minipro/default.nix b/pkgs/tools/misc/minipro/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "minipro";
> +    rev = version;
> +    sha256 = "sha256-Hyj2LyY7W8opjigH+QLHHbDyelC0LMgGgdN+u3nNoJc=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config which ];
> +  buildInputs = [ libusb1 ];
> +  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" "CC=cc" ];

Thanks for the feedback. I committed a slightly modified version to pick up the udev rules and bash completions.
