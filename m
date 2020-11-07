From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 07 Nov 2020 13:35:33 +0000
Message-ID: <103077.rc519178226@nixpkgs.nixlore.dev>
In-Reply-To: <103077.patch.80bff15d7b9b@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev> <103077.patch.80bff15d7b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#discussion_r519178226
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/colobot/data.nix b/pkgs/games/colobot/data.nix
> @@ -0,0 +1,39 @@
> [...]
> +    # skip music
> +    rm localSrc/music/CMakeLists.txt
> +    cd localSrc
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://colobot.info/";
> +    description = "Colobot: Gold Edition is a real-time strategy game, where you can program your bots";

Description for the data package should be specific, helps avoid people installing the wrong one
