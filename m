From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-credential-gopass: init at 1.12.0
Date: Fri, 26 Feb 2021 15:43:13 +0000
Message-ID: <114457.rc583729739@nixpkgs.nixlore.dev>
In-Reply-To: <114457.rc583679634@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev> <114457.rc583679634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457#discussion_r583729739
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1416,6 +1416,8 @@ in
>  
>    gopass-jsonapi = callPackage ../tools/security/gopass/jsonapi.nix { };
>  
> +  git-credential-gopass = callPackage ../tools/security/gopass/git-credential.nix { };

@benneti Actually, nvm we killed it about a month ago https://github.com/NixOS/nixpkgs/pull/109396
