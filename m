From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprland: init at 0.6.0beta
Date: Fri, 17 Jun 2022 11:47:36 +0000
Message-ID: <169960.rc900042474@nixpkgs.nixlore.dev>
In-Reply-To: <169960.rc898021759@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev> <169960.rc898021759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960#discussion_r900042474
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

> Hyprland requires a very specific, usually HEAD, version of wlroots to build, the version packaged in nixpkgs doesn't work with it.

Does it not compile with our version or is functionality broken? If not I would suggest to ignore upstreams preference a newer version.
