From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memorado: init at 0.3
Date: Tue, 11 Jul 2023 12:03:28 +0000
Message-ID: <242804.rc1259635339@nixpkgs.nixlore.dev>
In-Reply-To: <242804@nixpkgs.nixlore.dev>
References: <242804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242804#discussion_r1259635339
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashcards/default.nix b/pkgs/applications/misc/flashcards/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-aPnXazBWO+fjRbn1BzCO+kuYPT3y7SwPM97HK44Pm5Y=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    cmake

Are you sure `cmake` is needed? Meson supports it for finding dependencies but typically, `pkg-config` will be sufficient. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md> for more info.
