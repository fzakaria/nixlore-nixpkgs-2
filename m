From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert Emacs documentation from XML DocBook to Commonmark
Date: Mon, 30 Nov 2020 18:43:58 +0000
Message-ID: <105300.rc532818596@nixpkgs.nixlore.dev>
In-Reply-To: <105300.patch.19973c189383@nixpkgs.nixlore.dev>
References: <105300@nixpkgs.nixlore.dev> <105300.patch.19973c189383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105300#discussion_r532818596
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/emacs.section.md b/doc/builders/packages/emacs.section.md
> @@ -0,0 +1,119 @@
> [...]
> +}
> +```
> +
> +This provides a fairly full Emacs start file. It will load in addition to the user's presonal config. You can always disable it by passing `-q` to the Emacs command.
> +
> +Sometimes `emacsWithPackages` is not enough, as this package set has some priorities imposed on packages (with the lowest priority assigned to Melpa Unstable, and the highest for packages manually defined in `pkgs/top-level/emacs-packages.nix`). But you can't control this priorities when some package is installed as a dependency. You can override it on per-package-basis, providing all the required dependencies manually - but it's tedious and there is always a possibility that an unwanted dependency will sneak in through some other package. To completely override such a package you can use `overrideScope'`.
> +
> +```

```suggestion
```nix
```
