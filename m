From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 14:55:17 +0000
Message-ID: <158513.rc2443350504@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.a1e226bb975f@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.a1e226bb975f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443350504
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/pam-pwquality.nix b/nixos/tests/pam/pam-pwquality.nix
> @@ -0,0 +1,131 @@
> [...]
> +      "password"
> +    ];
> +
> +    enforce_for_root = true;
> +  };
> +in
> +{
> +  name = "pam-pwquality";

You could move this test to `nixos/tests/pam/` for findability.
