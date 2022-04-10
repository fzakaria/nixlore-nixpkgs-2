From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] soundux: init at 0.2.7
Date: Sun, 10 Apr 2022 12:39:37 +0000
Message-ID: <160181.rc846773537@nixpkgs.nixlore.dev>
In-Reply-To: <160181.patch.f085d17a21ba@nixpkgs.nixlore.dev>
References: <160181@nixpkgs.nixlore.dev> <160181.patch.f085d17a21ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160181#discussion_r846773537
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    exec = binaryName;
> +    icon = pname;
> +    desktopName = "Soundux";
> +    genericName = meta.description;
> +    categories = [ "Multimedia" ];

```suggestion
    categories = [ "Audio" ];
```
There is no such category (check [registered categories](https://specifications.freedesktop.org/menu-spec/latest/apa.html)). We can just use `Audio` here
