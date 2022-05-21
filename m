From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Sat, 21 May 2022 23:17:05 +0000
Message-ID: <173885.rc878770718@nixpkgs.nixlore.dev>
In-Reply-To: <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r878770718
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  meta = {
> +    description = "Multi-use TUI to audit wireless networks. ";
> +    homepage = "https://github.com/v1s1t0r1sh3r3/airgeddon";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ pedrohlc ];
> +    platforms = lib.platforms.linux;
> +  };
> +}

```suggestion
  meta = with lib {
    description = "Multi-use TUI to audit wireless networks. ";
    homepage = "https://github.com/v1s1t0r1sh3r3/airgeddon";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ pedrohlc ];
    platforms = platforms.linux;
  };
}
```
