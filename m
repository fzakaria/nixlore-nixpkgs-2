From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprland: init at 0.6.0beta
Date: Wed, 15 Jun 2022 14:00:02 +0000
Message-ID: <169960.rc898021759@nixpkgs.nixlore.dev>
In-Reply-To: <169960.patch.4979af055282@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev> <169960.patch.4979af055282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960#discussion_r898021759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprland/default.nix b/pkgs/applications/window-managers/hyprland/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "hyprland";
> +  version = "0.5.0beta";
> +
> +  src = fetchFromGitHub {
> +    owner = "vaxerski";
> +    repo = pname;
> +    rev = "v${version}";
> +    fetchSubmodules = true;

```suggestion
```
We fetch an unstable version of wlroots ourselves. Could we also use the version in nipxkgs?
