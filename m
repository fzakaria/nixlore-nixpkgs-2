From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthesia: init at 10.9
Date: Wed, 18 Oct 2023 12:57:30 +0000
Message-ID: <245088.rc1363836530@nixpkgs.nixlore.dev>
In-Reply-To: <245088@nixpkgs.nixlore.dev>
References: <245088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245088#discussion_r1363836530
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/synthesia/default.nix b/pkgs/games/synthesia/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A fun way to learn how to play the piano";
> +    homepage = "https://synthesiagame.com/";
> +    downloadPage = "https://synthesiagame.com/download";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ ners ];

```suggestion
    maintainers = with maintainers; [ ners ];
    platforms = ???
```
