From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xfce.xfce4-time-out-plugin: init at 1.1.2
Date: Mon, 03 Oct 2022 21:26:37 +0000
Message-ID: <193477.rc986242561@nixpkgs.nixlore.dev>
In-Reply-To: <193477.patch.176727c2e794@nixpkgs.nixlore.dev>
References: <193477@nixpkgs.nixlore.dev> <193477.patch.176727c2e794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193477#discussion_r986242561
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  sha256 = "sha256-xfkQjlUfvm0YXs3bRJD4W/71VkaPq3Y+cDFVNiL/bjc=";
> +
> +  buildInputs = [
> +    gtk3 libxfce4ui libxfce4util xfce4-panel xfconf
> +  ];
> +
> +  meta = with lib; {
> +    description = "Xfce panel plugin acts like pomodoro";

```suggestion
    description = "Panel plug-in to take periodical breaks from the computer";
```
