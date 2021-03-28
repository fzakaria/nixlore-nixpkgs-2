From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3wm.i3-auto-layout: init at 0.2.0
Date: Sun, 28 Mar 2021 16:40:52 +0000
Message-ID: <117870.rc602901410@nixpkgs.nixlore.dev>
In-Reply-To: <117870.patch.38a5da70882b@nixpkgs.nixlore.dev>
References: <117870@nixpkgs.nixlore.dev> <117870.patch.38a5da70882b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117870#discussion_r602901410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/auto-layout.nix b/pkgs/applications/window-managers/i3/auto-layout.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # Currently no tests are implemented, so we avoid building the package twice
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Automatic, optimal tiling for i3wm";
> +    homepage = "https://github.com/chmln/i3-auto-layout";
> +    license = licenses.mit;
> +    maintainers = [ ];

Adding yourself as a maintainer is required.
