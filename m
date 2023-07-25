From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Tue, 25 Jul 2023 08:26:58 +0000
Message-ID: <244647.rc1273184655@nixpkgs.nixlore.dev>
In-Reply-To: <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev> <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#discussion_r1273184655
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

I think wrapGAppsHook4 is most often put in nativeBuildInputs. What's the reason to put it in propagatedNativeBuildInputs here?
