From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice: darwin support
Date: Tue, 13 Dec 2022 18:19:07 +0000
Message-ID: <198257.rc1047561435@nixpkgs.nixlore.dev>
In-Reply-To: <198257.rc1007949077@nixpkgs.nixlore.dev>
References: <198257@nixpkgs.nixlore.dev> <198257.rc1007949077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198257#discussion_r1047561435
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

We'll switch to meson on the next version bump and drop this patch.
