From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordbook: init at unstable-2022-11-02
Date: Thu, 03 Nov 2022 05:41:47 +0000
Message-ID: <194581.rc1012517987@nixpkgs.nixlore.dev>
In-Reply-To: <194581.rc1012407143@nixpkgs.nixlore.dev>
References: <194581@nixpkgs.nixlore.dev> <194581.rc1012407143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194581#discussion_r1012517987
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wordbook/default.nix b/pkgs/applications/misc/wordbook/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    gtk4
> +    librsvg
> +    libadwaita
> +    gobject-introspection

It still need `gobject-introspection` in buildInputs, when build this with newest `unstable-smll` commit.
