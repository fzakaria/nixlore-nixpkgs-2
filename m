From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img: init 0.5.11
Date: Wed, 29 Sep 2021 21:33:19 +0000
Message-ID: <139917.rc718901239@nixpkgs.nixlore.dev>
In-Reply-To: <139917.rc718898089@nixpkgs.nixlore.dev>
References: <139917@nixpkgs.nixlore.dev> <139917.rc718898089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139917#discussion_r718901239
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/img/default.nix b/pkgs/development/tools/img/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  vendorSha256 = null;
> +
> +  postPatch = ''
> +    V={newgidmap,newgidmap} \
> +      substituteInPlace ./internal/unshare/unshare.c \
> +        --replace "/usr/bin/$V" "${wrapperDir}/$V"

What do you mean?
