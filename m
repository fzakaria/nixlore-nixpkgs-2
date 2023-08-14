From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2ps: init at 1.2
Date: Mon, 14 Aug 2023 21:49:12 +0000
Message-ID: <248008.rc1294002101@nixpkgs.nixlore.dev>
In-Reply-To: <248008.patch.95a20b3f39be@nixpkgs.nixlore.dev>
References: <248008@nixpkgs.nixlore.dev> <248008.patch.95a20b3f39be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248008#discussion_r1294002101
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/u2ps/default.nix b/pkgs/tools/text/u2ps/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    longDescription = ''
> +      U2ps is a text to postscript converter similar to a2ps,
> +      with emphasis on Unicode support.
> +    '';
> +    homepage = "https://github.com/arsv/u2ps";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.athas ];
> +    platforms = platforms.unix;

Set `meta.mainProgram` to the name of the "most important" executable.
