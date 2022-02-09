From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: remove
Date: Wed, 09 Feb 2022 13:36:24 +0000
Message-ID: <158581.rc802667642@nixpkgs.nixlore.dev>
In-Reply-To: <158581.patch.cdfac76b72a4@nixpkgs.nixlore.dev>
References: <158581@nixpkgs.nixlore.dev> <158581.patch.cdfac76b72a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158581#discussion_r802667642
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1113,6 +1115,7 @@ mapAliases ({
>    webkitgtk24x-gtk3 = throw "webkitgtk24x-gtk3 has been removed because it's insecure. Please use webkitgtk."; # added 2019-12-05
>    webkitgtk24x-gtk2 = throw "webkitgtk24x-gtk2 has been removed because it's insecure. Please use webkitgtk."; # added 2019-12-05
>    weechat-matrix-bridge = weechatScripts.weechat-matrix-bridge; # added 2018-09-06
> +  whirlpool-gui = "throw whirlpool-gui has been removed nixpkgs as it depended on an insecure version of Electron."; # added 2022-02-08q

```suggestion
  whirlpool-gui = throw "whirlpool-gui has been removed as it depended on an insecure version of Electron."; # added 2022-02-08
```
