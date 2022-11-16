From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexgui: init at unstable-2022-5-30
Date: Wed, 16 Nov 2022 22:42:35 +0000
Message-ID: <200737.rc1024577819@nixpkgs.nixlore.dev>
In-Reply-To: <200737.rc1024449205@nixpkgs.nixlore.dev>
References: <200737@nixpkgs.nixlore.dev> <200737.rc1024449205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200737#discussion_r1024577819
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hexgui/default.nix b/pkgs/games/hexgui/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir $out;
> +    cp -r bin lib $out
> +    wrapProgram $out/bin/hexgui --prefix PATH : ${jdk}/bin
> +  '';
> +
> +  meta = {
> +    description = "HexGui";
> +    longDescription = "GUI for the board game Hex (and Y)";

I was going off of this https://github.com/NixOS/nixpkgs/blob/16f4e04658c2ab10114545af2f39db17d51bd1bd/pkgs/applications/version-management/gitlab/default.nix#L220-L221
