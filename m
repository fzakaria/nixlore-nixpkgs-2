From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adw-gtk3: init at 3.7
Date: Wed, 14 Sep 2022 00:33:30 +0000
Message-ID: <191117.rc970191066@nixpkgs.nixlore.dev>
In-Reply-To: <191117.patch.79a0dd5f4885@nixpkgs.nixlore.dev>
References: <191117@nixpkgs.nixlore.dev> <191117.patch.79a0dd5f4885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191117#discussion_r970191066
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adw-gtk3/default.nix b/pkgs/data/themes/adw-gtk3/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "The theme from libadwaita ported to GTK-3";
> +    homepage = "https://github.com/lassekongo83/adw-gtk3";
> +    license = licenses.lgpl21Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ "ciferkey" ];

Please add yourself to `maintainers/maintainer-list.nix` in a separate commit ~~`maintainers: ciferkey`~~ `maintainers: add ciferkey` and change this to:

```suggestion
    maintainers = with maintainers; [ ciferkey ];
```

**Edit:** Sorry I provided a wrong commit msg, I just force pushed to fix that.
