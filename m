From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on Intel DDX drivers
Date: Mon, 22 Jun 2020 12:40:54 +0000
Message-ID: <91261.rc443529012@nixpkgs.nixlore.dev>
In-Reply-To: <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
References: <91261@nixpkgs.nixlore.dev> <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91261#discussion_r443529012
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -96,6 +96,44 @@
> [...]
> +   and <literal>modesetting</literal> (included in the <package>xorg-server</package> itself).
> +   The default is <literal>modesetting</literal>.
> +  </para>
> +  <para>
> +   The first driver is specific to Intel GPUs but is not recommended by most distribution:
> +   it lacks several modern features (Glamor, 2D graphics acceleration via OpenGL, is not
> +   possible with the latest DRI 3). The package was also last updated in 2015.
> +   The second is a generic driver which uses the kernel

```suggestion
   The second is a generic driver which uses the kernel
```

We should probably flip the two paragraphs - Start with the recommended driver, list the alternative second.

I'd personally also not number them ( "The first…The second"), but just call them by name.
