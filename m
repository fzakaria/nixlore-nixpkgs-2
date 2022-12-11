From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Sun, 11 Dec 2022 01:31:53 +0000
Message-ID: <200788.rc1045157666@nixpkgs.nixlore.dev>
In-Reply-To: <200788.rc1043098679@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.rc1043098679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1045157666
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    sha256 = "csapIeVB0FrLnmtUmLrRe8y54xmK50X30CV476DXEZI=";
> +  };
> +
> +  modRoot = "cli";
> +
> +  vendorSha256 = "Kx/CLFv23h2TmGe8Jwu+S3QcONfqeHk2fCW1na75c0s=";
> +
> +  nativeBuildInputs = [

@milahu i've updated this, just curious what is the diference between them? Reading this just made me more confused https://nixos.org/manual/nixpkgs/stable/#variables-specifying-dependencies
