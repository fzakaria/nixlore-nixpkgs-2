From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Mon, 22 Feb 2021 01:35:11 +0000
Message-ID: <113935.rc579903957@nixpkgs.nixlore.dev>
In-Reply-To: <113935.patch.1ee4be2377f5@nixpkgs.nixlore.dev>
References: <113935@nixpkgs.nixlore.dev> <113935.patch.1ee4be2377f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113935#discussion_r579903957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchurl {
> +    url =
> +      "https://sourceforge.net/projects/freeplane/files/freeplane%20stable/freeplane_bin-${version}.zip/download";
> +    sha1 = "1038fc4e3b5fa86643e6d49d225fd811936c95fa";
> +  };
> +
> +  nativeBuildInputs = [ unzip makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
