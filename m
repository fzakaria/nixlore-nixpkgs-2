From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklock: init at 2.0.1
Date: Sun, 28 Aug 2022 12:40:51 +0000
Message-ID: <186055.rc956722631@nixpkgs.nixlore.dev>
In-Reply-To: <186055.patch.edc3ece6df8f@nixpkgs.nixlore.dev>
References: <186055@nixpkgs.nixlore.dev> <186055.patch.edc3ece6df8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186055#discussion_r956722631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/gtklock/default.nix b/pkgs/tools/wayland/gtklock/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pam
> +, scdoc
> +, gtk3
> +, pkg-config
> +, gtk-layer-shell
> +, wayland
> +}:
> +stdenv.mkDerivation rec {

```suggestion
}:

stdenv.mkDerivation rec {
```
