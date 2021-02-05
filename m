From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switcheroo-control: init at 2.3
Date: Fri, 05 Feb 2021 16:27:45 +0000
Message-ID: <95337.rc571090718@nixpkgs.nixlore.dev>
In-Reply-To: <95337.patch.2d0ccc0ec085@nixpkgs.nixlore.dev>
References: <95337@nixpkgs.nixlore.dev> <95337.patch.2d0ccc0ec085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95337#discussion_r571090718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/switcheroo-control/default.nix b/pkgs/os-specific/linux/switcheroo-control/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-Dhwdbdir=${placeholder "out"}/etc/udev/hwdb.d"
> +  ];
> +  
> +  meta = with lib; {
> +    description = "D-Bus service to check the availability of dual-GPU";
> +    homepage = "https://gitlab.freedesktop.org/hadess/switcheroo-control/";
> +    changelog = "https://gitlab.freedesktop.org/hadess/switcheroo-control/-/blob/${version}/NEWS";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```
