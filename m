From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursor-theme: init at 2020-02-24
Date: Mon, 03 Jul 2023 20:45:02 +0000
Message-ID: <241054.rc1251270812@nixpkgs.nixlore.dev>
In-Reply-To: <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
References: <241054@nixpkgs.nixlore.dev> <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241054#discussion_r1251270812
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursor-theme/default.nix b/pkgs/data/icons/vimix-cursor-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An x-cursor theme inspired by Materia design and based on caitaine-cursors";
> +    homepage = "https://github.com/vinceliuice/Vimix-cursors";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.bryceberger ];

```suggestion
    maintainers = with maintainers; [ bryceberger ];
```
