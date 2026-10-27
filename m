From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Tue, 27 Oct 2026 08:01:24 +0000
Message-ID: <575637.rc4386264728@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4386264728
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027080124.wltZKDAdQ1Xsr37JQWNEKSsa8ckMqXpjEDipkZfYpZs@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # buildInputs
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  libxkbcommon,
> +
> +  # passthru
> +  nix-update-script,

```suggestion
  fetchFromCodeberg,
  lib,
  libxkbcommon,
  nix-update-script,
  pkg-config,
  stdenv,
  wayland,
  wayland-protocols,
  wayland-scanner,
  zig_0_16,
```

cleanup
