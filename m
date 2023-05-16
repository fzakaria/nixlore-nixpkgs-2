From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] script-directory: init at 1.1.0
Date: Tue, 16 May 2023 20:31:02 +0000
Message-ID: <232287.rc1195664231@nixpkgs.nixlore.dev>
In-Reply-To: <232287.rc1195629345@nixpkgs.nixlore.dev>
References: <232287@nixpkgs.nixlore.dev> <232287.rc1195629345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232287#discussion_r1195664231
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/script-directory/default.nix b/pkgs/tools/misc/script-directory/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-X5RWCJQUqDnG2umcCk5KS6HQinTJVapBHp6szEmbc4U=";
> +  };
> +
> +  installPhase = ''
> +    install -D --target-directory="$out/bin" sd
> +    install -D --target-directory="$out/share/zsh/site-functions" _sd
> +  '';

patsh seems like quite a nice script :D
