From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliphist: init at 0.1.0
Date: Tue, 21 Sep 2021 09:27:33 +0000
Message-ID: <138752.rc712862903@nixpkgs.nixlore.dev>
In-Reply-To: <138752.rc712680487@nixpkgs.nixlore.dev>
References: <138752@nixpkgs.nixlore.dev> <138752.rc712680487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138752#discussion_r712862903
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/cliphist/default.nix b/pkgs/tools/wayland/cliphist/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sentriz";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-CZW7dhOd7E74VNjnvhxvSSUZQtbkGi4uRUM9YQCuJZw=";
> +  };
> +
> +  vendorSha256 = "sha256-rxE4fNS3THWAfqIpKLPQ+a9dl1fDnIlMfvblb7JqfBc=";

Hi, I am new to Nix and this is my first submission - still very much of a neophyte. The package installs fine when I do `nix-env -f . -iA cliphist` from the local repo. Can you please tell me how should I go about double-checking it?
