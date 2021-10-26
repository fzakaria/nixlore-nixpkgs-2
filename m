From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entangle: init at 3.0
Date: Tue, 26 Oct 2021 21:22:30 +0000
Message-ID: <142887.rc736931874@nixpkgs.nixlore.dev>
In-Reply-To: <142887.patch.78709f61dad7@nixpkgs.nixlore.dev>
References: <142887@nixpkgs.nixlore.dev> <142887.patch.78709f61dad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142887#discussion_r736931874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/entangle/default.nix b/pkgs/applications/video/entangle/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  # Disable building of doc/reference since it requires network connection to render XML to HTML
> +
> +  preConfigure = ''
> +    sed -i "/subdir('reference')/d" /build/source/docs/meson.build
> +  '';
> +
> +  preBuild = ''

```suggestion
```
