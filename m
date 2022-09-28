From: "Vivien-lelouette" <Vivien-lelouette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Wed, 28 Sep 2022 13:16:16 +0000
Message-ID: <95412.c1260899246@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-1260899246
X-GitHub-Login: Vivien-lelouette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 

I too am waiting for this to be merged.
In the mean time, I added the package to my configuration (see [this file on my repo](https://github.com/Vivien-lelouette/nixos-configuration/blob/main/packages/appmenu-gtk3-module/default.nix)). In this file, I added the fixes talked about in this [comment of @CertainLach](https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-921914764).
It works on VirtManager, but not on Gimp or Ardour with the following error: 

```
GTK+ module /run/current-system/sw/lib/gtk-3.0/modules/libappmenu-gtk-module.so cannot be loaded.
GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported.
```

Did somebody managed to make it work with Gimp and/or Ardour ?
Also, is this PR still alive ?

Best regards,
Lelouette Vivien.
