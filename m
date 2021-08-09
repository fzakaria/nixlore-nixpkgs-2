From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: init at 1.10.2
Date: Mon, 09 Aug 2021 20:20:42 +0000
Message-ID: <125466.rc685493947@nixpkgs.nixlore.dev>
In-Reply-To: <125466.rc644692091@nixpkgs.nixlore.dev>
References: <125466@nixpkgs.nixlore.dev> <125466.rc644692091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125466#discussion_r685493947
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hydra/default.nix b/pkgs/applications/misc/hydra/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorSha256 = "1ba2g2fzhpml5b8kz2y15ng83l7884mzn6rl1qj4dlwz6vhhx6qq";
> +
> +  subPackages = [ "." ];
> +
> +  buildFlags = [ "-tags sqlite" ];
> +
> +  doCheck = false;

> Apologies my initial need for this package has been de-prioritised atm.

It's OK. Let's not keep this open and stale. I'll close the PR and we can continue in the future. Feel free to request my review.
