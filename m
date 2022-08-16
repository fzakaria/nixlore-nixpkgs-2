From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: compile schema
Date: Tue, 16 Aug 2022 21:03:44 +0000
Message-ID: <186965.rc947248392@nixpkgs.nixlore.dev>
In-Reply-To: <186965.patch.d14d17e0f103@nixpkgs.nixlore.dev>
References: <186965@nixpkgs.nixlore.dev> <186965.patch.d14d17e0f103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186965#discussion_r947248392
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -30,15 +35,55 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ gobject-introspection meson ninja pkg-config scdoc vala wrapGAppsHook ];
> +  nativeBuildInputs = [
> +    bash-completion
> +    # cmake # currently conflicts with meson
> +    fish
> +    glib
> +    gobject-introspection
> +    # installShellFiles # already installing automatically

```suggestion
```
