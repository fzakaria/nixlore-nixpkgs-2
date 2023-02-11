From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legdur: init at 0.3.0
Date: Sat, 11 Feb 2023 21:05:47 +0000
Message-ID: <215172.rc1103697277@nixpkgs.nixlore.dev>
In-Reply-To: <215172.patch.243c4214f279@nixpkgs.nixlore.dev>
References: <215172@nixpkgs.nixlore.dev> <215172.patch.243c4214f279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215172#discussion_r1103697277
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/legdur/default.nix b/pkgs/tools/misc/legdur/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  cargoSha256 = "sha256-JLiAwgghgaoINEo10My2Tc6vG9iaNL1mOe4fG/udcGw=";
> +
> +  meta = with lib; {
> +    description = "keep your legacy durable, detect changes to your directories over time";
> +    homepage = "https://git.sr.ht/~cyplo/legdur";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ _0x4A6F ];
> +    platforms = platforms.unix;

This is already the default for `buildRustPackage`.
```suggestion
```
