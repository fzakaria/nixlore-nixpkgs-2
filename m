From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: add desktop item
Date: Tue, 01 Jun 2021 16:32:07 +0000
Message-ID: <124891.rc643269317@nixpkgs.nixlore.dev>
In-Reply-To: <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
References: <124891@nixpkgs.nixlore.dev> <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124891#discussion_r643269317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/antimony/default.nix b/pkgs/applications/graphics/antimony/default.nix
> @@ -1,12 +1,29 @@
> [...]
> +    terminal = "false";
> +    categories = "Graphics;Science;Engineering";
> +    mimeType = "application/x-extension-sb;application/x-antimony;";
> +    extraEntries = ''
> +      StartupWMClass=antimony
> +      Version=1.0
> +    '';
> +  };

```suggestion
```
