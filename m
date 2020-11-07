From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 07 Nov 2020 15:39:36 +0000
Message-ID: <103077.rc519189457@nixpkgs.nixlore.dev>
In-Reply-To: <103077.patch.80bff15d7b9b@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev> <103077.patch.80bff15d7b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#discussion_r519189457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/colobot/data.nix b/pkgs/games/colobot/data.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cd localSrc
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://colobot.info/";
> +    description = "Colobot: Gold Edition is a real-time strategy game, where you can program your bots";
> +    licenses = licenses.gpl3;
> +    platforms = platforms.linux ++ platforms.darwin;

Why is this different from the game?
```suggestion
    platforms = platforms.unix;
```

Also maintainers are missing in both.
