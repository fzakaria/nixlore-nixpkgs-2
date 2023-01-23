From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compdb: init at 0.2.0
Date: Mon, 23 Jan 2023 13:25:26 +0000
Message-ID: <210570.rc1084053446@nixpkgs.nixlore.dev>
In-Reply-To: <210570.rc1083747684@nixpkgs.nixlore.dev>
References: <210570@nixpkgs.nixlore.dev> <210570.rc1083747684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210570#discussion_r1084053446
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38609,4 +38609,6 @@ with pkgs;
>    tubekit = callPackage ../applications/networking/cluster/tubekit/wrapper.nix { };
>  
>    tubekit-unwrapped = callPackage ../applications/networking/cluster/tubekit { };
> +
> +  compdb = python3Packages.callPackage ../development/python-modules/compdb { };

Makes sense.
But in reality they are not sorted (or then there's additional logic on top of that which I don't understand), so I don't know where this package belongs.
