From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Tue, 15 Aug 2023 19:38:22 +0000
Message-ID: <247909.rc1295032303@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1295032303
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/ragnarwm/default.nix b/pkgs/applications/window-managers/ragnarwm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "ragnarwm";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cococry";
> +    repo = "Ragnar";
> +    rev = "4b485b78fefb7539b17b1115b3f75eb0c481ea55";
> +    sha256 = "sha256-SZWhmFNmS2oLdO9BnPzimoind1452v/EEQzadc5A+bI";

`sha256` is the legacy name, before the SRI hash format was added & preferred.

```suggestion
    hash = "sha256-SZWhmFNmS2oLdO9BnPzimoind1452v/EEQzadc5A+bI";
```
