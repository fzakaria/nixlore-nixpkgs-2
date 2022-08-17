From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tart: init at 0.32.1
Date: Wed, 17 Aug 2022 21:32:54 +0000
Message-ID: <172380.rc948444532@nixpkgs.nixlore.dev>
In-Reply-To: <172380.patch.3350c87b999b@nixpkgs.nixlore.dev>
References: <172380@nixpkgs.nixlore.dev> <172380.patch.3350c87b999b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172380#discussion_r948444532
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10719,6 +10719,8 @@ with pkgs;
>  
>    tarssh = callPackage ../servers/tarssh { };
>  
> +  tart = callPackage ../tools/virtualization/tart {};

```suggestion
  tart = callPackage ../tools/virtualization/tart { };
```
