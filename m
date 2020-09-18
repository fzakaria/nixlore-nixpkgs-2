From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sameboy: init at 0.13.6
Date: Fri, 18 Sep 2020 12:18:42 +0000
Message-ID: <98177.rc490909659@nixpkgs.nixlore.dev>
In-Reply-To: <98177.patch.27000908ee03@nixpkgs.nixlore.dev>
References: <98177@nixpkgs.nixlore.dev> <98177.patch.27000908ee03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98177#discussion_r490909659
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/sameboy/default.nix b/pkgs/misc/emulators/sameboy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out/share/sameboy
> +    cp -r * $out/share/sameboy
> +    popd
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://sameboy.github.io";
> +    description = ''Game Boy, Game Boy Color, and Super Game Boy emulator'';

```suggestion
    description = "Game Boy, Game Boy Color, and Super Game Boy emulator";
```
