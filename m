From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Sun, 10 Jan 2021 23:42:32 +0000
Message-ID: <108738.rc554641345@nixpkgs.nixlore.dev>
In-Reply-To: <108738.rc553725594@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev> <108738.rc553725594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#discussion_r554641345
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    expat
> +    openssl
> +    xorg.libxcb
> +    x11
> +  ];

Thanks for the clarification.
