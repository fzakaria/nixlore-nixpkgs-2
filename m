From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-launchers: init at 0.2.0
Date: Thu, 16 Jul 2020 14:51:43 +0000
Message-ID: <93189.rc455847455@nixpkgs.nixlore.dev>
In-Reply-To: <93189.patch.b121a97e3287@nixpkgs.nixlore.dev>
References: <93189@nixpkgs.nixlore.dev> <93189.patch.b121a97e3287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93189#discussion_r455847455
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-launchers/default.nix b/pkgs/applications/misc/nwg-launchers/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "GTK-based launchers: application grid, button bar, dmenu for sway and other window managers";
> +    homepage = "https://github.com/nwg-piotr/nwg-launchers";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with stdenv.lib.maintainers; [ bbigras ];

```suggestion
    maintainers = with maintainers; [ bbigras ];
```
