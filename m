From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 29 May 2021 22:58:11 +0000
Message-ID: <124055.rc641993106@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641993106
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    license = licenses.agpl3Plus;
> +    homepage = "https://plausible.io/";
> +    description = " Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics.";
> +    maintainers = with maintainers; [ ma27 ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```
There should be no problem with darwin
