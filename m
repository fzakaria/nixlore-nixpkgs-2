From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxsession: init at 0.5.5
Date: Wed, 22 Jul 2020 14:47:14 +0000
Message-ID: <93645.rc458849285@nixpkgs.nixlore.dev>
In-Reply-To: <93645.patch.5f5165350cb3@nixpkgs.nixlore.dev>
References: <93645@nixpkgs.nixlore.dev> <93645.patch.5f5165350cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93645#discussion_r458849285
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxsession/default.nix b/pkgs/desktops/lxde/core/lxsession/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +let
> +  version = "0.5.5";
> +in
> +stdenv.mkDerivation {
> +
> +  pname = "lxsession";
> +  inherit version;

```suggestion

stdenv.mkDerivation rec {
  pname = "lxsession";
  version = "0.5.5";
```
