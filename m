From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neuralcoref: init at 4.0
Date: Sat, 13 Jun 2020 21:44:50 +0000
Message-ID: <90252.rc439771694@nixpkgs.nixlore.dev>
In-Reply-To: <90252.patch.7775cfbf0f48@nixpkgs.nixlore.dev>
References: <90252@nixpkgs.nixlore.dev> <90252.patch.7775cfbf0f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90252#discussion_r439771694
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7426,6 +7426,8 @@ in {
>  
>    rxv     = callPackage ../development/python-modules/rxv     { };
>  
> +  neuralcoref = callPackage ../development/python-modules/neuralcoref {};

please attempt to sort this
