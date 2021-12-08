From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: init at unstable-2021-12-02
Date: Wed, 08 Dec 2021 02:54:28 +0000
Message-ID: <149501.rc764512129@nixpkgs.nixlore.dev>
In-Reply-To: <149501.rc764507728@nixpkgs.nixlore.dev>
References: <149501@nixpkgs.nixlore.dev> <149501.rc764507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149501#discussion_r764512129
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    makeWrapper $out/lib/${pname}/${pname} $out/bin/${pname} --argv0 ${pname}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Reverse engineering of 3D Pinball for Windows – Space Cadet, a game bundled with Window";
> +    homepage = "https://github.com/k4zmu2a/SpaceCadetPinball";
> +    license = licenses.unfree;

BTW, I think it would be nice to have a comment clarifying this.
