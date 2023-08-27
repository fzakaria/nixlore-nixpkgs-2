From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlxmirror: init at 2023-07-05
Date: Sun, 27 Aug 2023 18:51:11 +0000
Message-ID: <250992.rc1306707136@nixpkgs.nixlore.dev>
In-Reply-To: <250992.patch.129c622d378f@nixpkgs.nixlore.dev>
References: <250992@nixpkgs.nixlore.dev> <250992.patch.129c622d378f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250992#discussion_r1306707136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlxmirror/default.nix b/pkgs/tools/wayland/wlxmirror/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, wayland
> +, libglvnd
> +, glfw-wayland
> +}:
> +
> +buildDotnetModule {
> +  pname = "wlxmirror";
> +  version = "2023-07-05";

```suggestion
  version = "unstable-2023-07-05";
```
or better use the new format based on the latest tag
