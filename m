From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virt-viewer: 9.0 -> 11; libgovirt: init at 0.3.8
Date: Wed, 16 Feb 2022 04:10:34 +0000
Message-ID: <160074.rc807519727@nixpkgs.nixlore.dev>
In-Reply-To: <160074.rc807336541@nixpkgs.nixlore.dev>
References: <160074@nixpkgs.nixlore.dev> <160074.rc807336541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160074#discussion_r807519727
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  propagatedBuildInputs = [
> +    librest
> +    libsoup
> +  ];
> +}

Ah yes of course, apologies. Added and rebased. Added myself as a maintainer since I’m adding the package, let me know if that doesn’t make sense.
