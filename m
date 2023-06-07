From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh: init at 0.4.1
Date: Wed, 07 Jun 2023 11:43:56 +0000
Message-ID: <236398.rc1221441423@nixpkgs.nixlore.dev>
In-Reply-To: <236398.patch.f14e6d63c6c5@nixpkgs.nixlore.dev>
References: <236398@nixpkgs.nixlore.dev> <236398.patch.f14e6d63c6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236398#discussion_r1221441423
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ]
> +  );
> +
> +  # Some tests require network access which is not available in nix build sandbox.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Efficient IPFS for the whole world right now.";

```suggestion
    description = "Efficient IPFS for the whole world right now";
```
