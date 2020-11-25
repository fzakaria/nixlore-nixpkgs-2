From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] acpica-tools: 20200430 -> 20200925 (and remove redundant iasl package)
Date: Wed, 25 Nov 2020 23:48:22 +0000
Message-ID: <101821.rc530697246@nixpkgs.nixlore.dev>
In-Reply-To: <101821.patch.891166199917@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev> <101821.patch.891166199917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821#discussion_r530697246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4696,8 +4696,6 @@ in
>  
>    i-score = libsForQt514.callPackage ../applications/audio/i-score { };
>  
> -  iasl = callPackage ../development/compilers/iasl { };

Please add an alias that throws that the package was removed.
