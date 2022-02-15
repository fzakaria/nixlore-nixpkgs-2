From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaytools: init at 0.1.0
Date: Tue, 15 Feb 2022 02:26:01 +0000
Message-ID: <160084.rc806395326@nixpkgs.nixlore.dev>
In-Reply-To: <160084.patch.e93bb42cd7cb@nixpkgs.nixlore.dev>
References: <160084@nixpkgs.nixlore.dev> <160084.patch.e93bb42cd7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160084#discussion_r806395326
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaytools/default.nix b/pkgs/tools/wayland/swaytools/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  passthru.updateScript = ./update.py;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tmccombs/swaytools";
> +    description = "Collection of simple tools for sway (and i3)";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ atila ];
> +    platforms = platforms.all;

```suggestion
```

Python packages are not set `meta.platforms` (even because Python is not on all platforms).
