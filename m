From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_newsflash:_1.4.1_=E2=86=92_1.4.2?=
Date: Sun, 20 Jun 2021 16:34:32 +0000
Message-ID: <127557.rc654959394@nixpkgs.nixlore.dev>
In-Reply-To: <127557.patch.35e8ddfac39b@nixpkgs.nixlore.dev>
References: <127557@nixpkgs.nixlore.dev> <127557.patch.35e8ddfac39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127557#discussion_r654959394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
> @@ -100,5 +94,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://gitlab.com/news-flash/news_flash_gtk";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ kira-bruneau ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```

rust is only available on unix.
