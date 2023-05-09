From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayosd: init at unstable-2023-05-09
Date: Tue, 09 May 2023 19:58:55 +0000
Message-ID: <230872.rc1189075412@nixpkgs.nixlore.dev>
In-Reply-To: <230872.patch.cd736119562f@nixpkgs.nixlore.dev>
References: <230872@nixpkgs.nixlore.dev> <230872.patch.cd736119562f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230872#discussion_r1189075412
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/osd.nix b/pkgs/applications/window-managers/sway/osd.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-/va3ES6HqFLh3+YFjyj8/x65wvkW0cU9v3fl6pEQ084=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    gtk3

Doesn't require `wrapGAppsHook` somewhere?
