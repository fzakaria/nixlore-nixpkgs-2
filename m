From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlxmirror: init at 2023-07-05
Date: Sun, 27 Aug 2023 18:51:41 +0000
Message-ID: <250992.rc1306707182@nixpkgs.nixlore.dev>
In-Reply-To: <250992.patch.129c622d378f@nixpkgs.nixlore.dev>
References: <250992@nixpkgs.nixlore.dev> <250992.patch.129c622d378f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250992#discussion_r1306707182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlxmirror/default.nix b/pkgs/tools/wayland/wlxmirror/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ln -s $out/bin/WlxMirror $out/bin/wlxmirror
> +  '';
> +
> +  meta = {
> +    platforms = lib.platforms.linux;
> +    description = "Display your screen in a window and pass mouse events";
> +    homepage = "https://github.com/galister/wlxmirror";
> +    license = lib.licenses.gpl3Only;

```suggestion
    description = "Display your screen in a window and pass mouse events";
    homepage = "https://github.com/galister/wlxmirror";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
```
