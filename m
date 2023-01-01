From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] classicube: add .desktop file
Date: Sun, 01 Jan 2023 09:54:53 +0000
Message-ID: <207282.rc1059730338@nixpkgs.nixlore.dev>
In-Reply-To: <207282.patch.cb7ce15ad123@nixpkgs.nixlore.dev>
References: <207282@nixpkgs.nixlore.dev> <207282.patch.cb7ce15ad123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207282#discussion_r1059730338
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -75,6 +90,10 @@ stdenv.mkDerivation rec {
>      wrapProgram "$out/bin/ClassiCube" \
>        --run 'mkdir -p "$HOME/.local/share/ClassiCube"' \
>        --run 'cd       "$HOME/.local/share/ClassiCube"'
> +    runHook postInstall

Should be executed the very last in the installPhase
