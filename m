From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] femtolisp: init at 2023-07-12
Date: Thu, 13 Jul 2023 03:05:28 +0000
Message-ID: <243160.rc1261925970@nixpkgs.nixlore.dev>
In-Reply-To: <243160.patch.7f150e001643@nixpkgs.nixlore.dev>
References: <243160@nixpkgs.nixlore.dev> <243160.patch.7f150e001643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243160#discussion_r1261925970
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/femtolisp/default.nix b/pkgs/development/interpreters/femtolisp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "femtolisp";
> +  version = "unstable-2023-07-12";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~ft";
> +    repo = pname;
> +    rev = "b3a21a0ff408e559639f6c31e1a2ab970787567f";
> +    sha256 = "sha256-PE/xYhfhn0xv/kJWsS07fOF2n5sXP666vy7OVaNxc7Y=";

```suggestion
    hash = "sha256-PE/xYhfhn0xv/kJWsS07fOF2n5sXP666vy7OVaNxc7Y=";
```
