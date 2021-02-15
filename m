From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formiko: init at 1.4.3
Date: Mon, 15 Feb 2021 09:13:55 +0000
Message-ID: <113141.rc576040589@nixpkgs.nixlore.dev>
In-Reply-To: <113141.rc575857153@nixpkgs.nixlore.dev>
References: <113141@nixpkgs.nixlore.dev> <113141.rc575857153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113141#discussion_r576040589
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/formiko/default.nix b/pkgs/applications/editors/formiko/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    gtkspell3
> +    librsvg
> +    pygobject3
> +    webkitgtk
> +  ];
> +
> +  # Needs a display
> +  doCheck = false;

It works but it seems like there isn't any test suite, it's just trying to launch the app and the build just waits for someone to close it (which will never happen).
