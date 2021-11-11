From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiji: init at 20201104-1356
Date: Thu, 11 Nov 2021 13:06:54 +0000
Message-ID: <145027.rc747483725@nixpkgs.nixlore.dev>
In-Reply-To: <145027.patch.7b25314c0aec@nixpkgs.nixlore.dev>
References: <145027@nixpkgs.nixlore.dev> <145027.patch.7b25314c0aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145027#discussion_r747483725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    genericName = niceName;
> +    categories = "Education;Science;ImageProcessing;";
> +    terminal = false;
> +    startupNotify = true;
> +    extraEntries = ''
> +      Version=1.0
> +      TryExec=fiji
> +      X-GNOME-FullName=${niceName}

```suggestion
    desktopName = "Fiji Is Just ImageJ";
    genericName = "Fiji Is Just ImageJ";
    categories = "Education;Science;ImageProcessing;";
    terminal = false;
    startupNotify = true;
    extraEntries = ''
      Version=1.0
      TryExec=fiji
      X-GNOME-FullName=Fiji Is Just ImageJ
```
