From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Tue, 05 Oct 2021 11:53:52 +0000
Message-ID: <139144.rc722163447@nixpkgs.nixlore.dev>
In-Reply-To: <139144.patch.66c6489fd917@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.patch.66c6489fd917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r722163447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atkmm/2.36.nix b/pkgs/development/libraries/atkmm/2.36.nix
> @@ -0,0 +1,33 @@
> [...]
> +    updateScript = gnome.updateScript {
> +      packageName = pname;
> +      versionPolicy = "odd-unstable";
> +    };
> +  };
> +
> +  meta = {
> +    description = "C++ wrappers for ATK accessibility toolkit";

Missing maintainer
