From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrctl: init at 0.2.1
Date: Fri, 04 Jun 2021 15:01:53 +0000
Message-ID: <125579.rc645642645@nixpkgs.nixlore.dev>
In-Reply-To: <125579.rc645383405@nixpkgs.nixlore.dev>
References: <125579@nixpkgs.nixlore.dev> <125579.rc645383405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125579#discussion_r645642645
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlrctl/default.nix b/pkgs/tools/wayland/wlrctl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~brocellous";
> +    repo = "wlrctl";
> +    rev = "v${version}";
> +    sha256 = "039cxc82k7x473n6d65jray90rj35qmfdmr390zy0c7ic7vn4b78";
> +  };
> +  dontUseCmakeConfigure = true;
> +  nativeBuildInputs = [ cmake meson pkg-config scdoc ninja ];

removed cmake
