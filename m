From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mousai: init at 0.3.1
Date: Thu, 08 Apr 2021 00:18:35 +0000
Message-ID: <118498.rc609154804@nixpkgs.nixlore.dev>
In-Reply-To: <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev> <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498#discussion_r609154804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  preFixup = ''
> +    wrapPythonPrograms
> +  '';
> +
> +  postPatch = ''
> +    chmod +x build-aux/meson/postinstall.py
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';

```suggestion
```
