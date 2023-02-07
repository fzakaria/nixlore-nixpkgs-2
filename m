From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legdur: init at 0.3.0
Date: Tue, 07 Feb 2023 21:59:19 +0000
Message-ID: <215172.rc1099307551@nixpkgs.nixlore.dev>
In-Reply-To: <215172.patch.243c4214f279@nixpkgs.nixlore.dev>
References: <215172@nixpkgs.nixlore.dev> <215172.patch.243c4214f279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215172#discussion_r1099307551
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/legdur/default.nix b/pkgs/tools/misc/legdur/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  meta = {
> +    description = "keep your legacy durable, detect changes to your directories over time";
> +    homepage = "https://git.sr.ht/~cyplo/legdur";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ _0x4A6F ];
> +    platforms = lib.platforms.unix;
> +  };

```suggestion
  meta = with lib; {
    description = "keep your legacy durable, detect changes to your directories over time";
    homepage = "https://git.sr.ht/~cyplo/legdur";
    license = licenses.agpl3Only;
    maintainers = with maintainers; [ _0x4A6F ];
    platforms = platforms.unix;
  };
```
