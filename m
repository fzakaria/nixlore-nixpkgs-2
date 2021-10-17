From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Sun, 17 Oct 2021 02:22:14 +0000
Message-ID: <130151.rc730340942@nixpkgs.nixlore.dev>
In-Reply-To: <130151.patch.ae5b37c833e7@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.patch.ae5b37c833e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r730340942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/keysmith.nix b/pkgs/applications/plasma-mobile/keysmith.nix
> @@ -0,0 +1,38 @@
> [...]
> +, kdbusaddons
> +, ki18n
> +, kirigami2
> +, kwindowsystem
> +, libsodium
> +, qtquickcontrols2
> +}:
> +mkDerivation rec {

```suggestion

mkDerivation rec {
```
