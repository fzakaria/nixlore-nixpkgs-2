From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.65 -> 2.1.66 + refactor
Date: Sun, 03 Sep 2023 10:46:17 +0000
Message-ID: <252981.rc1314232297@nixpkgs.nixlore.dev>
In-Reply-To: <252981.patch.5ccdb37a8b1f@nixpkgs.nixlore.dev>
References: <252981@nixpkgs.nixlore.dev> <252981.patch.5ccdb37a8b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252981#discussion_r1314232297
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -275,9 +280,10 @@ python3.pkgs.buildPythonApplication {
>        people's names and faces, brushing up on geography, mastering long poems,
>        or even practicing guitar chords!
>      '';
> +    homepage = "https://apps.ankiweb.net";
>      license = licenses.agpl3Plus;
>      platforms = platforms.mesaPlatforms;
> -    maintainers = with maintainers; [ oxij euank ];
> +    maintainers = with maintainers; [ euank oxij paveloom ];

Happy to have your help maintaining, thank you!
