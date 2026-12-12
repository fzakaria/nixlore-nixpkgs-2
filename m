From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: make applications a folder (#592785)
Date: Sat, 12 Dec 2026 23:14:31 +0000
Message-ID: <592791.rc4901160205@nixpkgs.nixlore.dev>
In-Reply-To: <592791.rc4709369856@nixpkgs.nixlore.dev>
References: <592791@nixpkgs.nixlore.dev> <592791.rc4709369856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592791#discussion_r4901160205
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
> @@ -255,7 +255,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
>  
> -    ln -s "$desktopItem/share/applications" $out/share/
> +    mkdir -p "$out/share/applications"

@b0inbot any status on this?
