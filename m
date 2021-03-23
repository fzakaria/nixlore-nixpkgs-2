From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3wsr: init at 1.3.1
Date: Tue, 23 Mar 2021 17:09:27 +0000
Message-ID: <117377.rc599768893@nixpkgs.nixlore.dev>
In-Reply-To: <117377.patch.0b5a056d820e@nixpkgs.nixlore.dev>
References: <117377@nixpkgs.nixlore.dev> <117377.patch.0b5a056d820e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117377#discussion_r599768893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wsr.nix b/pkgs/applications/window-managers/sway/wsr.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ libxcb ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Automatically change sway workspace names based on their contents";
> +    longDescription = ''
> +      Automatically sets the workspace names to match the windows on the workspace. The chosen name for a workspace is a composite of the app_id or WM_CLASS X11 window property for each window in a workspace.

Please break the line after ~100 characters.
