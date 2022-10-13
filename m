From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Thu, 13 Oct 2022 03:10:19 +0000
Message-ID: <195371.rc994068968@nixpkgs.nixlore.dev>
In-Reply-To: <195371.r1139957001@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.r1139957001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r994068968
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wayqt/default.nix b/pkgs/os-specific/linux/wayqt/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/desktop-frameworks/wayqt";
> +    description = "Qt-based library to handle Wayland and Wlroots protocols to be used with any Qt project";
> +    maintainers = with maintainers; [ atemu ];
> +    platform = platforms.linux;

```suggestion
    inherit (wayland.meta) platforms;
```
