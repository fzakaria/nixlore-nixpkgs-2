From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-unstable: init at 2.23.11
Date: Mon, 01 Aug 2022 21:38:35 +0000
Message-ID: <184327.rc934939755@nixpkgs.nixlore.dev>
In-Reply-To: <184327.patch.4b82b992a6e6@nixpkgs.nixlore.dev>
References: <184327@nixpkgs.nixlore.dev> <184327.patch.4b82b992a6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184327#discussion_r934939755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/unstable.nix b/pkgs/misc/lilypond/unstable.nix
> @@ -0,0 +1,17 @@
> [...]
> +  version = "2.23.11";
> +
> +in
> +
> +(lilypond.override {
> +  inherit guile;
> +}).overrideAttrs (oldAttrs: {
> +  inherit version;

```suggestion
(lilypond.override {
  inherit guile;
}).overrideAttrs (oldAttrs: rec {
  version = "2.23.11";
```
