From: "remunds" <remunds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Wed, 18 Nov 2020 23:45:42 +0000
Message-ID: <104160.rc526497371@nixpkgs.nixlore.dev>
In-Reply-To: <104160.rc526155818@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev> <104160.rc526155818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#discussion_r526497371
X-GitHub-Login: remunds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev =  "1.0.0";
> +    sha256 = "sha256-gv9knhG1/HOUsIyPWfBRBpJWg/bfRXbbg/x2QDgSmls=";
> +  };
> +
> +  buildInputs = [ glib nodePackages.typescript ];
> +
> +
> +  uuid = "pop-shell@system76.com";

I'm not sure. Just saw this being set in all the other extensions. 
Should i remove it?
