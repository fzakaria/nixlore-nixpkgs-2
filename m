From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice: darwin support
Date: Fri, 28 Oct 2022 11:15:33 +0000
Message-ID: <198257.rc1007949077@nixpkgs.nixlore.dev>
In-Reply-To: <198257.patch.88880a8fb3d9@nixpkgs.nixlore.dev>
References: <198257@nixpkgs.nixlore.dev> <198257.patch.88880a8fb3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198257#discussion_r1007949077
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/no-version-script-ld-flag.patch b/pkgs/applications/virtualization/libgovirt/no-version-script-ld-flag.patch
> @@ -0,0 +1,14 @@
> [...]
> +-	-no-undefined						\
> +-	-Wl,--version-script=$(srcdir)/govirt.sym
> ++	-no-undefined
> + 
> + libgovirt_la_CFLAGS = \
> + 	$(WARNINGFLAGS_C)
> +
> +Diff finished.  Fri Oct 28 10:36:38 2022

https://gitlab.gnome.org/GNOME/libgovirt/-/issues/8
