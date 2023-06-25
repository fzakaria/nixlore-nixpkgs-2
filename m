From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-unstable: 2023-04-14 -> 2023-06-24
Date: Sun, 25 Jun 2023 04:49:01 +0000
Message-ID: <232600.rc1241029585@nixpkgs.nixlore.dev>
In-Reply-To: <232600.rc1241027575@nixpkgs.nixlore.dev>
References: <232600@nixpkgs.nixlore.dev> <232600.rc1241027575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232600#discussion_r1241029585
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diffimg/default.nix b/pkgs/development/python-modules/diffimg/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "b82f0bb416f100f9105ccccf1995872b29302461";
> +    hash = "sha256-H/UQsqyfdnlESBe7yRu6nK/0dakQkAfeFaZNwjCMvdM=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace diffimg/test.py \
> +      --replace "from diff import diff" "from diffimg.diff import diff"
> +  '';

good point, done
