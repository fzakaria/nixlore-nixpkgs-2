From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayfire: 0.7.2 -> 0.7.5
Date: Fri, 31 Mar 2023 22:13:03 +0000
Message-ID: <220714.rc1154947839@nixpkgs.nixlore.dev>
In-Reply-To: <220714.patch.2c98c9d34ad8@nixpkgs.nixlore.dev>
References: <220714@nixpkgs.nixlore.dev> <220714.patch.2c98c9d34ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220714#discussion_r1154947839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
> @@ -1,23 +1,47 @@
> [...]
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-iQUBuNjbZuf51A69RC6NsMHFZCFRv+d9XZ0HtP6OpOA=";
>    };
>  
> -  nativeBuildInputs = [ meson ninja pkg-config wayland ];
> +  nativeBuildInputs = [
> +    meson

same here
