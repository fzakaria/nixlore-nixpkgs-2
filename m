From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a4term: init at 0.2.2
Date: Tue, 25 Jul 2023 09:42:57 +0000
Message-ID: <245247.rc1273279987@nixpkgs.nixlore.dev>
In-Reply-To: <245247.patch.a32d2b196369@nixpkgs.nixlore.dev>
References: <245247@nixpkgs.nixlore.dev> <245247.patch.a32d2b196369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245247#discussion_r1273279987
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/a4term/default.nix b/pkgs/tools/misc/a4term/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "A dynamic terminal window manager";
> +    homepage = "https://www.a4term.com/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ onemoresuza ];
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
