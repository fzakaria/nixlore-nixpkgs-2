From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Sat, 06 May 2023 14:38:35 +0000
Message-ID: <228506.rc1186706022@nixpkgs.nixlore.dev>
In-Reply-To: <228506.patch.77a95ebc947a@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.patch.77a95ebc947a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1186706022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -0,0 +1,69 @@
> [...]
> +      $out/data/legion_gui.desktop \
> +      $out/share/applications/legion_gui.desktop \
> +      --replace \
> +        "/usr/share/icons/legion_logo.png" \
> +        "$out/${python3.sitePackages}/legion_logo.png" \
> +      --replace \
> +        "/usr/local/bin/legion_gui" \
> +        "$out/bin/legion_gui"

```suggestion
      --replace "/usr/share/icons/legion_logo.png" "$out/${python3.sitePackages}/legion_logo.png" \
      --replace "/usr/local/bin/legion_gui" "$out/bin/legion_gui"
```
nit
