From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatotray: init at 3.3
Date: Mon, 29 Mar 2021 15:30:48 +0000
Message-ID: <117224.rc603394274@nixpkgs.nixlore.dev>
In-Reply-To: <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
References: <117224@nixpkgs.nixlore.dev> <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117224#discussion_r603394274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gatotray/default.nix b/pkgs/tools/system/gatotray/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ gdk-pixbuf gtk2 ];
> +
> +  dontConfigure = true;
> +
> +  preInstall = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/icons

```suggestion
    mkdir -p $out/bin $out/share/applications $out/share/icons
```
