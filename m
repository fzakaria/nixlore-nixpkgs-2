From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Mon, 22 Feb 2021 17:33:41 +0000
Message-ID: <114000.rc580443923@nixpkgs.nixlore.dev>
In-Reply-To: <114000.patch.dd8805658ec2@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.patch.dd8805658ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r580443923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,64 +1,119 @@
> [...]
> +  '';
> +
>    meta = with lib; {
> -    homepage = "http://www.freedesktop.org/wiki/Software/Plymouth";
> -    description = "A graphical boot animation";
> +    homepage = "https://www.freedesktop.org/wiki/Software/Plymouth/";
> +    description = "Boot splash and boot logger";
>      license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```

see https://gitlab.freedesktop.org/plymouth/plymouth/-/blob/master/src/main.c#L8
