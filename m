From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parrot: init at 1.6.0
Date: Tue, 22 Aug 2023 15:18:54 +0000
Message-ID: <250640.rc1301812193@nixpkgs.nixlore.dev>
In-Reply-To: <250640.rc1301690759@nixpkgs.nixlore.dev>
References: <250640@nixpkgs.nixlore.dev> <250640.rc1301690759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250640#discussion_r1301812193
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parrot/default.nix b/pkgs/applications/audio/parrot/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg yt-dlp ]}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description =
> +      "A hassle-free, highly performant, host-it-yourself Discord music bot ";

Trailing space was a copy-paste error, reduced the description down
