From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Tue, 27 Oct 2026 07:59:01 +0000
Message-ID: <575637.rc4386251377@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4386251377
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027075901.l0ZAmLUv2K48II3AlvG0PS-GsR-nhNyfW_vCxuP6sMk@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    pkg-config
> +    wayland-scanner
> +  ];
> +
> +  buildInputs = [
> +    wayland
> +    wayland-protocols
> +    libxkbcommon

```suggestion
    libxkbcommon
    wayland
    wayland-protocols
    wayland-scanner
```
