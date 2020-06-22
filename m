From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on Intel DDX drivers
Date: Mon, 22 Jun 2020 12:46:03 +0000
Message-ID: <91261.rc443531887@nixpkgs.nixlore.dev>
In-Reply-To: <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
References: <91261@nixpkgs.nixlore.dev> <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91261#discussion_r443531887
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -96,6 +96,44 @@
> [...]
> +   The second is a generic driver which uses the kernel
> +   <link xlink:href="https://en.wikipedia.org/wiki/Mode_setting">mode setting</link>
> +   (KMS) mechanism. This driver supports Glamor and is more actively maintained but may
> +   perform worse in some cases (like in old chipsets).
> +  </para>
> +  <para>
> +   The results vary depending on the hardware, so you may have to try both drivers.
> +   You can set the driver as follows:

This paragraph suggests how to use something else than the default, so it should probably be moved between the one explaining the default (`modesetting`) and specific alternatives (`intel`). You might just want to name the option that needs to be set to use something else, but not use not-yet-explained drivers (and put the specific example on how to use `intel` below the paragraph using it).
