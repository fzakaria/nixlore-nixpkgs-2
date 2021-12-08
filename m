From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: init at unstable-2021-12-02
Date: Wed, 08 Dec 2021 02:35:44 +0000
Message-ID: <149501.rc764506024@nixpkgs.nixlore.dev>
In-Reply-To: <149501.patch.19b685cfe0db@nixpkgs.nixlore.dev>
References: <149501@nixpkgs.nixlore.dev> <149501.patch.19b685cfe0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149501#discussion_r764506024
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mv $out/bin/${pname} $out/lib/${pname}
> +    install ${assets}/*.{DAT,DOC,MID,BMP,INF} ${assets}/Sounds/*.WAV $out/lib/${pname}
> +
> +    makeWrapper $out/lib/${pname}/${pname} $out/bin/${pname} --argv0 ${pname}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Reverse engineering of 3D Pinball for Windows – Space Cadet, a game bundled with Window";

```suggestion
    description = "Reverse engineering of 3D Pinball for Windows – Space Cadet, a game bundled with Windows";
```
