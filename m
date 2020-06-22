From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on Intel DDX drivers
Date: Mon, 22 Jun 2020 12:46:36 +0000
Message-ID: <91261.rc443532191@nixpkgs.nixlore.dev>
In-Reply-To: <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
References: <91261@nixpkgs.nixlore.dev> <91261.patch.1b17b3b915fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91261#discussion_r443532191
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -96,6 +96,44 @@
> [...]
> +<programlisting>
> +  <xref linkend="opt-services.xserver.videoDrivers"/> = [ "intel" ];
> +  <xref linkend="opt-services.xserver.deviceSection"/> = ''
> +    Option "DRI" "2"
> +    Option "TearFree" "true"
> +  '';
> +</programlisting>
> +  </para>

This should stay in the `modesetting` paragraph, of course, and be before suggesting alternatives.
