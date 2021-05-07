From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Fri, 07 May 2021 22:33:43 +0000
Message-ID: <115011.rc628581221@nixpkgs.nixlore.dev>
In-Reply-To: <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r628581221
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    url = "https://github.com/mawww/kakoune/raw/master/doc/kakoune_logo.svg";
> +    sha256 = "1x9gdrnrqgzvr1ixr6s8ff6cvz01yp2xdh5ad6nbh6p2d094h617";
> +    name = "kakoune.svg";
> +  };
> +
> +in crystal.buildCrystalPackage {
> +  pname = "kakoune-cr";
> +  version = "0.1.0";

```suggestion
  version = "unstable-2021-04-30";
```
There's no reference to `0.1.0` (anymore) in the upstream repo. So I changed it.
