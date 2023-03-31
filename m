From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.0.1
Date: Fri, 31 Mar 2023 22:30:32 +0000
Message-ID: <192465.rc1154956138@nixpkgs.nixlore.dev>
In-Reply-To: <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev> <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465#discussion_r1154956138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/upscayl/default.nix b/pkgs/applications/video/upscayl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 rec {
> +  inherit pname version src;
> +
> +  name = pname;
> +

```suggestion
```
that would remove version
