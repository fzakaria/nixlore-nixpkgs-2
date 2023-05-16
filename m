From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Tue, 16 May 2023 20:17:42 +0000
Message-ID: <226519.rc1195651823@nixpkgs.nixlore.dev>
In-Reply-To: <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev> <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#discussion_r1195651823
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-fprintd.nix b/pkgs/applications/window-managers/sway/lock-fprintd.nix
> @@ -0,0 +1,80 @@
> [...]
> +, dbus
> +, fprintd
> +, unstableGitUpdater
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "swaylock-fprintd";
> +  version = "unstable-20230130";

```suggestion
  version = "unstable-2023-01-30";
```

The format documented in the manual for unstable git versions is `unstable-YYYY-MM-DD` (this may have been my bad in the derivation I wrote...)
