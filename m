From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Thu, 23 Feb 2023 03:20:15 +0000
Message-ID: <217402.rc1115202678@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113734448@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113734448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1115202678
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = "Active window border replacement for window managers.";
> +    homepage = "https://github.com/deter0/xborder";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ elnudev ];
> +    platforms = platforms.linux;
> +  };

If the example in libuv quoted above - and below, again

https://github.com/pikajude/nixpkgs/commit/eea78e554e03906524f87406bb3a17d5c5264029

is not convincing, and you believe there is absolutely nothing wrong in code like

```nix
   platforms = with platforms; linux ++ darwin;
```

then I have no more educational devices to rely on. Copy-paste as you wish.
