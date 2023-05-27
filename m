From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: add systemd configuration
Date: Sat, 27 May 2023 15:56:31 +0000
Message-ID: <231108.rc1208047927@nixpkgs.nixlore.dev>
In-Reply-To: <231108.patch.51fd00925fe9@nixpkgs.nixlore.dev>
References: <231108@nixpkgs.nixlore.dev> <231108.patch.51fd00925fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231108#discussion_r1208047927
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -85,7 +86,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  passthru.tests.connman = lib.nixosTests.gnupg;
> +  passthru.tests.connman = nixosTests.gnupg;

I think this is the result of me copy-pasting and forgetting to change the name.
Can you fix the name?
