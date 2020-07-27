From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnix-hashes: init at 0.1.0
Date: Mon, 27 Jul 2020 22:16:28 +0000
Message-ID: <93778.rc461201897@nixpkgs.nixlore.dev>
In-Reply-To: <93778.patch.7be286f133f0@nixpkgs.nixlore.dev>
References: <93778@nixpkgs.nixlore.dev> <93778.patch.7be286f133f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93778#discussion_r461201897
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26366,6 +26366,8 @@ in
>  
>    nixpkgs-fmt = callPackage ../tools/nix/nixpkgs-fmt { };
>  
> +  rnix-hashes= callPackage ../tools/package-management/rnix-hashes { };

```suggestion
  rnix-hashes = callPackage ../tools/package-management/rnix-hashes { };
```
