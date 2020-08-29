From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc -> Languages & Frameworks -> Rust: Update
Date: Sat, 29 Aug 2020 16:03:01 +0000
Message-ID: <95165.rc479663528@nixpkgs.nixlore.dev>
In-Reply-To: <95165.patch.cd2dab91d69a@nixpkgs.nixlore.dev>
References: <95165@nixpkgs.nixlore.dev> <95165.patch.cd2dab91d69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95165#discussion_r479663528
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -467,8 +468,15 @@ Mozilla provides an overlay for nixpkgs to bring a nightly version of Rust into
> [...]
> -[nixpkgs-mozilla](https://github.com/mozilla/nixpkgs-mozilla),
> +### Rust overlay installation
> +
> +You can use this overlay by either changing your local nixpkgs configuration,
> +or by adding the overlay declaratively in a nix expression,  e.g. in `configuration.nix`.
> +For more information see [#sec-overlays-install](the manual on installing overlays).
> +
> +### Imperative rust overlay installation

```suggestion
#### Imperative rust overlay installation
```
