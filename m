From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: init at 1.10.2
Date: Sat, 07 Aug 2021 19:02:17 +0000
Message-ID: <125466.rc684666782@nixpkgs.nixlore.dev>
In-Reply-To: <125466.rc644692091@nixpkgs.nixlore.dev>
References: <125466@nixpkgs.nixlore.dev> <125466.rc644692091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125466#discussion_r684666782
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

@CMCDragonkai Please address @SuperSandro2000's review request - check if the tests don't fail, and if they do and you can't make them succeed, write a comment above `doCheck = false;` explaining what's wrong.
