From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-wallpapers: init at 1.0
Date: Tue, 29 Mar 2022 23:58:56 +0000
Message-ID: <166269.rc838000625@nixpkgs.nixlore.dev>
In-Reply-To: <166269.patch.927d83e62fa3@nixpkgs.nixlore.dev>
References: <166269@nixpkgs.nixlore.dev> <166269.patch.927d83e62fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166269#discussion_r838000625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/whitesur-wallpapers/default.nix b/pkgs/data/misc/whitesur-wallpapers/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "vinceliuice";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-76oxSsjK5vuGgb1wQOEXNi/76e9yqHQoXxANqzrkbl8=";
> +  };
> +
> +  nativeBuildInputs = [ bash ];
> +

```suggestion
```
part of stdenv
