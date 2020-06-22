From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on Intel DDX drivers
Date: Mon, 22 Jun 2020 12:37:51 +0000
Message-ID: <91261.rc443527279@nixpkgs.nixlore.dev>
In-Reply-To: <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
References: <91261@nixpkgs.nixlore.dev> <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91261#discussion_r443527279
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -96,6 +96,44 @@
> [...]
> +  <para>
> +   There are two choices for Intel graphics driver in X.org:
> +   <literal>intel</literal> (provided by the package <package>xf86-video-intel</package>)
> +   and <literal>modesetting</literal> (included in the <package>xorg-server</package> itself).
> +   The default is <literal>modesetting</literal>.
> +  </para>
> +  <para>
> +   The first driver is specific to Intel GPUs but is not recommended by most distribution:

```suggestion
   The first driver is specific to Intel GPUs, but not recommended by most distributions, as
```
