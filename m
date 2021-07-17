From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.editables: init at 0.2
Date: Sat, 17 Jul 2021 19:17:15 +0000
Message-ID: <130463.rc671733596@nixpkgs.nixlore.dev>
In-Reply-To: <130463.patch.8323847eee73@nixpkgs.nixlore.dev>
References: <130463@nixpkgs.nixlore.dev> <130463.patch.8323847eee73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130463#discussion_r671733596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/editables/default.nix b/pkgs/development/python-modules/editables/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  # Tests not included in archive.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Editable installations";
> +    homepage = https://github.com/pfmoore/editables;

```suggestion
    homepage = "https://github.com/pfmoore/editables";
```
also missing maintainer.
