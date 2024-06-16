From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Sun, 16 Jun 2024 01:39:30 +0000
Message-ID: <194714.rc1641591832@nixpkgs.nixlore.dev>
In-Reply-To: <194714@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r1641591832
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3909,6 +3909,8 @@ with pkgs;
>  
>    facter = callPackage ../tools/system/facter { };
>  
> +  factplusplus = callPackage ../applications/science/logic/factplusplus { };

Would you mind moving the package to [`by-name`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md)?
