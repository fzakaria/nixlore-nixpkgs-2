From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-credential-gopass: init at 1.12.0
Date: Fri, 26 Feb 2021 14:45:44 +0000
Message-ID: <114457.rc583688752@nixpkgs.nixlore.dev>
In-Reply-To: <114457.rc583679634@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev> <114457.rc583679634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457#discussion_r583688752
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1416,6 +1416,8 @@ in
>  
>    gopass-jsonapi = callPackage ../tools/security/gopass/jsonapi.nix { };
>  
> +  git-credential-gopass = callPackage ../tools/security/gopass/git-credential.nix { };

just the call or should I also move the .nix file?
I put it there because it only makes sense for people using gopass anyway or did you mean to just add an alias in addition?
