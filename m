From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 13:49:11 +0000
Message-ID: <236839.rc1226700555@nixpkgs.nixlore.dev>
In-Reply-To: <236839.rc1226547074@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev> <236839.rc1226547074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#discussion_r1226700555
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "deck";
> +  version = "1.22.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Kong";
> +    repo = "deck";
> +    rev = "v${version}";
> +    sha256 = "sha256-BCx4bw+FrnH291sp52Dz+dc6cYtoLAt8fmdF6YbmgOE=";

Thanks for the explanation. I've updated the code to use `hash` instead. 

To be honest I never understand why I need to specify *sha256* in a *sha256* hash... keyword *hash* makes more sense to me...
