From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.26.2 -> 0.26.5
Date: Fri, 06 Jan 2023 15:53:20 +0000
Message-ID: <208251.rc1063555465@nixpkgs.nixlore.dev>
In-Reply-To: <208251.rc1063528464@nixpkgs.nixlore.dev>
References: <208251@nixpkgs.nixlore.dev> <208251.rc1063528464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208251#discussion_r1063555465
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -218,6 +219,7 @@ buildPythonApplication rec {
>      license = licenses.gpl3Only;
>      changelog = "https://sw.kovidgoyal.net/kitty/changelog/";
>      platforms = platforms.darwin ++ platforms.linux;
> -    maintainers = with maintainers; [ tex rvolosatovs Luflosi ];
> +    broken = (stdenv.isDarwin && stdenv.isx86_64);

I'll try and remember this for the next version bump if I beat the bot.
