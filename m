From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Sun, 27 Mar 2022 14:40:16 +0000
Message-ID: <165781.rc835917395@nixpkgs.nixlore.dev>
In-Reply-To: <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev> <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#discussion_r835917395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dynablaster-revenge/default.nix b/pkgs/games/dynablaster-revenge/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    wrapProgram $out/bin/dynablaster --run "cd $out/share/dynablaster"
> +  '';
> +
> +  meta = with lib; {
> +    description = "This is a remake of the game Dynablaster, released by Hudson Soft in 1991";
> +    homepage    = "https://github.com/varnholt/dynablaster_revenge";
> +    maintainers = with maintainers; [ luz ];
> +    license     = with licenses; [zlib lgpl3Only];

```suggestion
    license     = with licenses; [ zlib lgpl3Only ];
```
