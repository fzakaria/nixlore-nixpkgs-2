From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliphist: init at 0.1.0
Date: Tue, 21 Sep 2021 23:41:16 +0000
Message-ID: <138752.rc713491011@nixpkgs.nixlore.dev>
In-Reply-To: <138752.rc713064858@nixpkgs.nixlore.dev>
References: <138752@nixpkgs.nixlore.dev> <138752.rc713064858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138752#discussion_r713491011
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/cliphist/default.nix b/pkgs/tools/wayland/cliphist/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-CZW7dhOd7E74VNjnvhxvSSUZQtbkGi4uRUM9YQCuJZw=";
> +  };
> +
> +  vendorSha256 = "sha256-rxE4fNS3THWAfqIpKLPQ+a9dl1fDnIlMfvblb7JqfBc=";
> +
> +  nativeBuildInputs = [ installShellFiles ];

I have removed the nativeBuildInputs but seems like it does not get built if I remove the vendorSha256?
