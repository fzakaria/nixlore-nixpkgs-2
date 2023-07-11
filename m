From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-which-key: init at 0.1.0
Date: Tue, 11 Jul 2023 13:17:48 +0000
Message-ID: <242456.rc1259723996@nixpkgs.nixlore.dev>
In-Reply-To: <242456.patch.a905df379928@nixpkgs.nixlore.dev>
References: <242456@nixpkgs.nixlore.dev> <242456.patch.a905df379928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242456#discussion_r1259723996
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlr-which-key/default.nix b/pkgs/tools/wayland/wlr-which-key/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pango
> +  ];
> +
> +  meta = with lib; {
> +    description = "Keymap manager for wlroots-based compositors";
> +    homepage = "https://github.com/MaxVerevkin/wlr-which-key";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ xlambein ];

```suggestion
    maintainers = with maintainers; [ xlambein ];
    platforms = platforms.linux;
```
