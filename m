From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beekeeper-studio: init at 1.10.2
Date: Fri, 23 Apr 2021 04:24:36 +0000
Message-ID: <120291.rc618928839@nixpkgs.nixlore.dev>
In-Reply-To: <120291.patch.9b6850eeb5ac@nixpkgs.nixlore.dev>
References: <120291@nixpkgs.nixlore.dev> <120291.patch.9b6850eeb5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120291#discussion_r618928839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  src = fetchurl {
> +    url =
> +      "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${version}/beekeeper-studio_${version}_amd64.deb";
> +    sha256 = "5ada21ded5afd15a9fde1d02a0fe150bd4bba4b3d5cb0cbc533fe4ea1049c720";
> +  };
> +
> +  nativeBuildInputs =
> +    [ autoPatchelfHook dpkg makeWrapper gobject-introspection wrapGAppsHook ];

```suggestion
  nativeBuildInputs = [ autoPatchelfHook dpkg makeWrapper gobject-introspection wrapGAppsHook ];
```
