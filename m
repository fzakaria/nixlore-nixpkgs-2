From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lune: 0.7.4 -> 0.7.11
Date: Tue, 26 Sep 2023 22:51:07 +0000
Message-ID: <257492.rc1337855540@nixpkgs.nixlore.dev>
In-Reply-To: <257492.patch.f5db02399ad8@nixpkgs.nixlore.dev>
References: <257492@nixpkgs.nixlore.dev> <257492.patch.f5db02399ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257492#discussion_r1337855540
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lune/default.nix b/pkgs/development/interpreters/lune/default.nix
> @@ -8,22 +8,17 @@
> [...]
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "rbx_binary-0.7.0" = "sha256-bwGCQMXN8VdycsyS7Om/9CKMkamAa0eBK2I2aPZ/sZs=";
> -    };
> -  };
> +  cargoSha256 = "sha256-1sacJvKDWFvqMEM1fwq0qzmPfxBbe1NTwzCPhiZwamY=";

```suggestion
  cargoHash = "sha256-1sacJvKDWFvqMEM1fwq0qzmPfxBbe1NTwzCPhiZwamY=";
```
