From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexgui: init at unstable-2022-5-30
Date: Fri, 18 Nov 2022 08:18:45 +0000
Message-ID: <200737.rc1026138203@nixpkgs.nixlore.dev>
In-Reply-To: <200737.rc1024449205@nixpkgs.nixlore.dev>
References: <200737@nixpkgs.nixlore.dev> <200737.rc1024449205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200737#discussion_r1026138203
X-GitHub-Login: SuperSandro2000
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

meta.description should be short but not that short.

> So the fact that the actual name of the app is "HexGui" shouldn't be documented anywhere?

Thats just a casing difference.
