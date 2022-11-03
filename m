From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deploykit: init at 1.0.1
Date: Thu, 03 Nov 2022 12:41:28 +0000
Message-ID: <199257.rc1012846389@nixpkgs.nixlore.dev>
In-Reply-To: <199257.rc1012801438@nixpkgs.nixlore.dev>
References: <199257@nixpkgs.nixlore.dev> <199257.rc1012801438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199257#discussion_r1012846389
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deploykit/default.nix b/pkgs/development/python-modules/deploykit/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-mQgv373BIlyNbm2+F6BqqdJkkJn4Cy5FNwQNAyBb/h4=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/numtide/deploykit/commit/44e3f12f2e65d11208e8809127dfe9a171a96db0.patch";
> +      hash = "sha256-5Q9oRKhvVe3IrErHj/OTP3hKNsZCdRR0EV4XjdqA/us=";
> +    })

I just made another release 1.0.1... This means the patch can be dropped: https://github.com/numtide/deploykit/releases/tag/1.0.1
