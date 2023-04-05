From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: enable dconf by default
Date: Wed, 05 Apr 2023 23:10:51 +0000
Message-ID: <196017.rc1159112647@nixpkgs.nixlore.dev>
In-Reply-To: <196017.patch.cc8ad21c3de4@nixpkgs.nixlore.dev>
References: <196017@nixpkgs.nixlore.dev> <196017.patch.cc8ad21c3de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196017#discussion_r1159112647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -345,6 +345,8 @@ in
>        services.accounts-daemon.enable = true;
>        # when changing an account picture the accounts-daemon reads a temporary file containing the image which systemsettings5 may place under /tmp
>        systemd.services.accounts-daemon.serviceConfig.PrivateTmp = false;
> +      # For GTK themes to work under Wayland.

```suggestion
      # Required by many gnome programs to work
```
