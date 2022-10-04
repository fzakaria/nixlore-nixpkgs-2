From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avogadro2: 1.95.1 -> 1.97.0
Date: Tue, 04 Oct 2022 14:14:19 +0000
Message-ID: <194421.rc986924085@nixpkgs.nixlore.dev>
In-Reply-To: <194421.rc986920684@nixpkgs.nixlore.dev>
References: <194421@nixpkgs.nixlore.dev> <194421.rc986920684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194421#discussion_r986924085
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/mmtf-cpp/default.nix b/pkgs/development/libraries/science/chemistry/mmtf-cpp/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mmtf-cpp";
> -  version = "1.0.0";

The mmtf-cpp package was automatically updated by the original PR and the update itself is completely valid. The problem is that avogadrolibs is not compatible with the new mmtf-cpp version. The next avogadrolibs release will probably fix this, for the moment I think it is OK to update all three packages and disable mmtf-cpp in avogadrolibs temporarily.
