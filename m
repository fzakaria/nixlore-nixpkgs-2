From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kingstvis: init at 3.6.1
Date: Mon, 24 Jul 2023 22:26:26 +0000
Message-ID: <243315.rc1272820359@nixpkgs.nixlore.dev>
In-Reply-To: <243315.rc1271573397@nixpkgs.nixlore.dev>
References: <243315@nixpkgs.nixlore.dev> <243315.rc1271573397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243315#discussion_r1272820359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kingstvis/default.nix b/pkgs/applications/science/electronics/kingstvis/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    url = "http://res.kingst.site/kfs/KingstVIS_v${version}.tar.gz";
> +    hash = "sha256-eZJ3RZWdmNx/El3Hh5kUf44pIwdvwOEkRysYBgUkS18=";
> +  };
> +
> +in
> +
> +buildFHSEnv {
> +  inherit name;

```suggestion
  name = "${pname}-${version}"
  inherit pname version;
```
we can solve this by doing something like this
