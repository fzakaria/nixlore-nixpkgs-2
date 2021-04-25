From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Sun, 25 Apr 2021 21:49:51 +0000
Message-ID: <120619.rc619884059@nixpkgs.nixlore.dev>
In-Reply-To: <120619.patch.281efa265179@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev> <120619.patch.281efa265179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#discussion_r619884059
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25795,6 +25795,10 @@ in
>  
>    secretscanner = callPackage ../tools/security/secretscanner { };
>  
> +  semiphemeral = callPackage ../tools/social/twitter/semiphemeral {
> +    inherit (python3Packages);
> +  };

```suggestion
  semiphemeral = callPackage ../tools/social/twitter/semiphemeral { };
```
