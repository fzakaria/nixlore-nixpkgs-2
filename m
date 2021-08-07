From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnott: init at 1.1.0
Date: Sat, 07 Aug 2021 04:21:30 +0000
Message-ID: <132968.rc684581356@nixpkgs.nixlore.dev>
In-Reply-To: <132968.patch.bd78959cba29@nixpkgs.nixlore.dev>
References: <132968@nixpkgs.nixlore.dev> <132968.patch.bd78959cba29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132968#discussion_r684581356
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/dnkl/fnott.git";
> +    rev = version;
> +    sha256 = "1xaz13iry3fdjhqk9xzg29kbv7hqj8dzzqxr5mhrj8f2m013jdc3";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config meson ninja scdoc wayland-protocols tllist ];

do you mind breaking these out to 1-per-line? a little crowded
