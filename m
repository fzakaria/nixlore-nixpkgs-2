From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 13 Apr 2024 10:38:36 +0000
Message-ID: <215551.rc1563943396@nixpkgs.nixlore.dev>
In-Reply-To: <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1563943396
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Block based hash optimized for disk images";
> +    homepage = "https://gitlab.com/nirs/blkhash";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ noisersup ];
> +    platforms = platforms.unix;

```suggestion
    mainProgram = "blksum";
    platforms = platforms.unix;
```
