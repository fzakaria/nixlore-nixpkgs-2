From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q4wine: init at 1.3.13
Date: Tue, 19 Oct 2021 01:53:31 +0000
Message-ID: <142087.rc731433531@nixpkgs.nixlore.dev>
In-Reply-To: <142087.patch.096c956ef732@nixpkgs.nixlore.dev>
References: <142087@nixpkgs.nixlore.dev> <142087.patch.096c956ef732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142087#discussion_r731433531
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/q4wine/default.nix b/pkgs/applications/misc/q4wine/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://q4wine.brezblock.org.ua/";
> +    description = "A Qt GUI for Wine to manage prefixes and applications";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ rkitover ];
> +    platforms = with platforms; linux ++ freebsd ++ darwin;

```suggestion
    platforms = platforms.unix;
```
