From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packaged jonaburgs picom fork
Date: Fri, 10 Jun 2022 11:59:22 +0000
Message-ID: <176610.rc894446822@nixpkgs.nixlore.dev>
In-Reply-To: <176610.patch.2892d2579d76@nixpkgs.nixlore.dev>
References: <176610@nixpkgs.nixlore.dev> <176610.patch.2892d2579d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176610#discussion_r894446822
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-jonaburg.nix b/pkgs/applications/window-managers/picom/picom-jonaburg.nix
> @@ -0,0 +1,13 @@
> [...]
> +  version = "1.0";
> +  src = fetchFromGitHub {
> +    owner = "jonaburg";
> +    repo = "picom";
> +    rev = "e3c19cd7d1108d114552267f302548c113278d45";
> +    sha256 = "4voCAYd0fzJHQjJo4x3RoWz5l3JJbRvgIXn1Kg6nz6Y=";
> +  };
> +  meta.description = "A Picom fork with some animations.";

```suggestion
  meta.description = "A Picom fork with some animations";
```
