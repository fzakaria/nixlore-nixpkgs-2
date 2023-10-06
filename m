From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps4: Init at 4.0.4
Date: Fri, 06 Oct 2023 12:04:39 +0000
Message-ID: <256065.rc1348632431@nixpkgs.nixlore.dev>
In-Reply-To: <256065.patch.e5ee2e443b79@nixpkgs.nixlore.dev>
References: <256065@nixpkgs.nixlore.dev> <256065.patch.e5ee2e443b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256065#discussion_r1348632431
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/4.nix b/pkgs/os-specific/linux/procps-ng/4.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  makeFlags = [ "usrbin_execdir=$(out)/bin" ]
> +    ++ lib.optionals watchOnly [ "watch" "PKG_LDFLAGS=" ];
> +
> +  enableParallelBuilding = true;
> +
> +  # Too red

?
