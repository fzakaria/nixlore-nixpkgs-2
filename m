From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added Telescope, a w3m-like gemini client
Date: Tue, 20 Jul 2021 09:05:19 +0000
Message-ID: <130630.rc672943479@nixpkgs.nixlore.dev>
In-Reply-To: <130630.patch.6671b113bd3a@nixpkgs.nixlore.dev>
References: <130630@nixpkgs.nixlore.dev> <130630.patch.6671b113bd3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130630#discussion_r672943479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/telescope/default.nix b/pkgs/applications/networking/browsers/telescope/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    libevent
> +    libressl
> +    ncurses
> +  ];
> +
> +  meta = with lib; {
> +    description = "Telescope is a w3m-like browser for Gemini";
> +    homepage = "telescope.omarpolo.com";

```suggestion
    homepage = "https://telescope.omarpolo.com/";
```
