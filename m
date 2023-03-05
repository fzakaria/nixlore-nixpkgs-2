From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: Use Ayatana app indicator instead of libappindicator
Date: Sun, 05 Mar 2023 16:47:23 +0000
Message-ID: <190942.rc1125698760@nixpkgs.nixlore.dev>
In-Reply-To: <190942.rc1123123811@nixpkgs.nixlore.dev>
References: <190942@nixpkgs.nixlore.dev> <190942.rc1123123811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190942#discussion_r1125698760
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/applet/default.nix b/pkgs/tools/networking/networkmanager/applet/default.nix
> @@ -19,7 +19,7 @@
>  , gobject-introspection
>  , python3
>  , gtk3
> -, libappindicator-gtk3
> +, libayatana-appindicator-gtk3

Thanks for the heads-up.
