From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on Intel DDX drivers
Date: Mon, 22 Jun 2020 06:18:43 +0000
Message-ID: <91261.rc443337666@nixpkgs.nixlore.dev>
In-Reply-To: <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
References: <91261@nixpkgs.nixlore.dev> <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91261#discussion_r443337666
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -96,6 +96,44 @@
> [...]
> +  <para>
> +   The first driver is specific to Intel GPUs but is not recommended by most distribution:
> +   it lacks several modern features (Glamor, 2D graphics acceleration via OpenGL, is not
> +   possible with the latest DRI 3). The package was also last updated in 2015.
> +   The second is a generic driver which uses the kernel
> +   <link xlink:href="https://en.wikipedia.org/wiki/Mode_setting">mode setting</link>
> +   (KMS) mechanism. This driver supports Glamor and is more actively maintained but may
> +   performe worse in some cases (like in old chipsets).

```suggestion
   perform worse in some cases (like in old chipsets).
```
