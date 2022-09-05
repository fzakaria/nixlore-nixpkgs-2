From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Mon, 05 Sep 2022 07:54:10 +0000
Message-ID: <170466.rc962596528@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#discussion_r962596528
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tokodon/default.nix b/pkgs/applications/misc/tokodon/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    qtquickcontrols2
> +    qttools
> +    qtwebsockets
> +    wrapQtAppsHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "a Mastodon client for Plasma and Plasma Mobile";

```suggestion
    description = "A Mastodon client for Plasma and Plasma Mobile";
```
