From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Tue, 25 Jul 2023 08:29:57 +0000
Message-ID: <244647.rc1273188285@nixpkgs.nixlore.dev>
In-Reply-To: <244647.rc1273184655@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev> <244647.rc1273184655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#discussion_r1273188285
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plots/default.nix b/pkgs/applications/misc/plots/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    repo = "Plots";
> +    rev = "v${version}";
> +    hash = "sha256-GjNpaorxkkhZsqrKq4kO5nqF5+4I4tmSc023AZpY8Sw=";
> +  };
> +
> +  propagatedNativeBuildInputs = [
> +    gobject-introspection
> +    wrapGAppsHook4

gobject-introspection is also not in propagated* in this example: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gnome.section.md#when-using-wrapgappshook-with-special-derivers-you-can-end-up-with-double-wrapped-binaries-ssec-gnome-common-issues-double-wrapped
