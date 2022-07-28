From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 28 Jul 2022 07:04:38 +0000
Message-ID: <183099.rc931853425@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc931620166@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc931620166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r931853425
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-JMhd2XdbjEN6SUzFgcBHd/dStiuYeXXis6pfijSfUso=";
> +  };
> +
> +  patches = [
> +    # Add compatibility with cryptography 37 (https://github.com/NXPmicro/spsdk/pull/43)
> +    (fetchpatch {
> +      url = "https://github.com/NXPmicro/spsdk/commit/a85b854de1093de593d27fa64de442224ab2e0fd.patch";

That’s right, I will add them. Though I think that the URL to where the patch came from is also useful, not only for documentation and attribution, but also to track progress on upstream merging it, so I will leave them in the comment. If there is any better way, please let me know.
