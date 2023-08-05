From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwg-look: init at v0.2.4
Date: Sat, 05 Aug 2023 01:37:23 +0000
Message-ID: <247157.rc1284936852@nixpkgs.nixlore.dev>
In-Reply-To: <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev> <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157#discussion_r1284936852
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nwg-piotr/nwg-look";
> +    description = "Nwg-look is a GTK3 settings editor, designed to work properly in wlroots-based Wayland environment.";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ max-amb ];

```suggestion
    maintainers = with maintainers; [ max-amb ];
    mainProgram = "nwg-look";
```
