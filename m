From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayr: init at 0.6.1
Date: Thu, 15 Jul 2021 17:08:16 +0000
Message-ID: <129902.rc670657948@nixpkgs.nixlore.dev>
In-Reply-To: <129902.patch.51dbc48b3bae@nixpkgs.nixlore.dev>
References: <129902@nixpkgs.nixlore.dev> <129902.patch.51dbc48b3bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129902#discussion_r670657948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swayr/default.nix b/pkgs/tools/wayland/swayr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "swayr";
> +  version = "0.6.0";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~tsdh";
> +    repo = "swayr";
> +    rev = "e2c4645aeb8db7952ecce84b571da7c53df18f12";

```suggestion
    rev = "v${version}";
```
