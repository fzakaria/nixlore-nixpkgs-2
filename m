From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Mon, 17 Aug 2020 15:15:45 +0000
Message-ID: <95437.rc471549527@nixpkgs.nixlore.dev>
In-Reply-To: <95437.patch.b5caca265e97@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.patch.b5caca265e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r471549527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -1,53 +1,66 @@
> [...]
> +    # Shouldn't be needed once https://gitlab.com/screenkey/screenkey/-/issues/122 is fixed.
>      intltool
> -
> +    # We are not sure why is this needed, but without it we get "file: command
> +    # not found" errors during build.
> +    file
>      wrapGAppsHook
> +    # https://github.com/NixOS/nixpkgs/issues/56943

```suggestion
    # for setup hook
```
