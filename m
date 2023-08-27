From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gow: init at 0-unstable-2025-03-28
Date: Sun, 27 Aug 2023 13:02:39 +0000
Message-ID: <238561.rc1306662114@nixpkgs.nixlore.dev>
In-Reply-To: <238561.rc1306660030@nixpkgs.nixlore.dev>
References: <238561@nixpkgs.nixlore.dev> <238561.rc1306660030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238561#discussion_r1306662114
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gow/default.nix b/pkgs/development/tools/gow/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    longDescription = ''
> +      Go Watch: missing watch mode for the go command. It's invoked exactly
> +      like go, but also watches Go files and reruns on changes.
> +    '';
> +    homepage = "https://github.com/mitranim/gow";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ jk ];
> +    platforms = platforms.unix;

Not anymore since:
*  #246386
