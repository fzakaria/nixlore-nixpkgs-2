From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Thu, 27 Apr 2023 14:59:42 +0000
Message-ID: <228506.rc1179296835@nixpkgs.nixlore.dev>
In-Reply-To: <228506.rc1179269843@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.rc1179269843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1179296835
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/default.nix b/pkgs/os-specific/linux/lenovo-legion/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A Linux kernel module for controlling fan and power in Lenovo Legion laptops";
> +    homepage = "https://github.com/johnfanv2/LenovoLegionLinux";
> +    license = lib.licenses.gpl2;

Thank you
