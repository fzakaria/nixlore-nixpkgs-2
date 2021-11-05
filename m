From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carp: 0.5.0 -> 0.5.3
Date: Fri, 05 Nov 2021 14:24:08 +0000
Message-ID: <142712.rc743705815@nixpkgs.nixlore.dev>
In-Reply-To: <142712.rc735158445@nixpkgs.nixlore.dev>
References: <142712@nixpkgs.nixlore.dev> <142712.rc735158445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142712#discussion_r743705815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
> @@ -3,13 +3,13 @@
>  haskellPackages.mkDerivation rec {
>  
>    pname = "carp";

> may I ask what formatter you use?

nixpkgs-fmt

> I always format at before submitting using nixfmt

Please use nixpkgs-fmt. nixfmt enforces very short lines and unnecessary line breaks for long strings like url.
Also both don't do proper whitespace fixing.

> IMO aren't beyond personal preferences.

That is not true. Having a uniform style makes it easier for new contributors to know how things are done and treewide changes are also easier done because you don't need to account for variances. 

Also from platforms the darwin can be removed. unix consists of linux and darwin.
