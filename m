From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degrib: init at 2.25
Date: Wed, 14 Jun 2023 12:22:32 +0000
Message-ID: <237714.rc1229521157@nixpkgs.nixlore.dev>
In-Reply-To: <237714.patch.787f64dbbc3a@nixpkgs.nixlore.dev>
References: <237714@nixpkgs.nixlore.dev> <237714.patch.787f64dbbc3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237714#discussion_r1229521157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/degrib/default.nix b/pkgs/applications/science/misc/degrib/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [
> +    tcl
> +    tcltls
> +    tk
> +  ];
> +
> +  # https://gis.stackexchange.com/questions/45259/how-to-compile-degrib-on-ubuntu-12-04-lts
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
