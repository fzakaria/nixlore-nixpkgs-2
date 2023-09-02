From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkscape: 1.2.2 -> 1.3, lib2geom: 1.2.2 -> 1.3
Date: Sat, 02 Sep 2023 13:03:36 +0000
Message-ID: <245431.rc1313826447@nixpkgs.nixlore.dev>
In-Reply-To: <245431.rc1313824049@nixpkgs.nixlore.dev>
References: <245431@nixpkgs.nixlore.dev> <245431.rc1313824049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245431#discussion_r1313826447
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -38,6 +38,7 @@
>  , python3
>  , substituteAll
>  , wrapGAppsHook
> +, libepoxy
>  , zlib
>  }:
>  let

I tried running `docs/poetry.sh` in `share/extensions` directory but could not reproduce the list – I got the following on both `INKSCAPE_1_3` and `master` bracnches:
```markdown
# Packages Used Directly

You must always include these in your package:

 * cssselect 1.2.0
 * lxml 4.9.3
 * numpy 1.25.2
 * packaging 23.1
 * pillow 9.5.0
 * pygobject 3.44.1
 * pyparsing 3.1.1
 * pyserial 3.5
 * scour 0.37


# Packages Used Indirectly

You may or may not need to include these, depending on if your packaging system automatically pulls in sub-deps:

 * pycairo >=1.16,<2.0
 * six >=1.9.0
```
