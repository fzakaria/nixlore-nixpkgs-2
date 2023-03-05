From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Sun, 05 Mar 2023 16:33:05 +0000
Message-ID: <187303.rc1125696567@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1125683617@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1125683617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1125696567
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    gtk3
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

evals ok

```
nix-repl> python3.pkgs.PyChromecast
«derivation /nix/store/8vk3iy90bcxf9klrbbiszkzcrr676ivi-python3.10-pychromecast-13.0.4.drv»
nix-repl> displaycal
«derivation /nix/store/60kf5hp91k1kh5wbhc246hnldlk32rz7-displaycal-3.9.10.drv»
```

python3.pkgs is the same thing as python3Packages
