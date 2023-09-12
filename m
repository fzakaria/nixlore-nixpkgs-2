From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tau-helium: init at 1.5.8
Date: Tue, 12 Sep 2023 17:11:51 +0000
Message-ID: <251902.rc1323339520@nixpkgs.nixlore.dev>
In-Reply-To: <251902.patch.d60b11202916@nixpkgs.nixlore.dev>
References: <251902@nixpkgs.nixlore.dev> <251902.patch.d60b11202916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251902#discussion_r1323339520
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tau-helium/default.nix b/pkgs/data/themes/tau-helium/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-Dgtk4=true"
> +    "-Dshell=false"
> +  ];
> +
> +  meta = with lib; {
> +    description = "The GTK/GNOME Shell theme for tauOS";
> +    homepage = "https://github.com/tau-OS/tau-helium";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
