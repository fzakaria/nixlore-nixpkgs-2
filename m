From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-typeracer: init at 2.0.2
Date: Wed, 16 Dec 2020 14:00:04 +0000
Message-ID: <93697.rc544319828@nixpkgs.nixlore.dev>
In-Reply-To: <93697.patch.f3f65a58b164@nixpkgs.nixlore.dev>
References: <93697@nixpkgs.nixlore.dev> <93697.patch.f3f65a58b164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93697#discussion_r544319828
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminal-typeracer/default.nix b/pkgs/applications/misc/terminal-typeracer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with stdenv.lib; {
> +    description = "An open source terminal based version of Typeracer written in rust";
> +    homepage = "https://gitlab.com/ttyperacer/terminal-typeracer";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ yoctocell ];
> +    platforms = platforms.x86_64;

Anything keeping us from setting this to `platforms.linux`?
