From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on Intel DDX drivers
Date: Mon, 22 Jun 2020 15:56:56 +0000
Message-ID: <91261.rc443662955@nixpkgs.nixlore.dev>
In-Reply-To: <91261.rc443531887@nixpkgs.nixlore.dev>
References: <91261@nixpkgs.nixlore.dev> <91261.rc443531887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91261#discussion_r443662955
X-GitHub-Login: rnhmjoj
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

Uhm, I'd rather keep the explanation of the drivers separate from the configuration. Anyway, I reorganized it a bit, better?
