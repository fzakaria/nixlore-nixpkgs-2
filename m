From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Mon, 15 May 2023 14:51:59 +0000
Message-ID: <231435.rc1193959045@nixpkgs.nixlore.dev>
In-Reply-To: <231435.rc1193951928@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev> <231435.rc1193951928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#discussion_r1193959045
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -164,6 +164,10 @@ in stdenv.mkDerivation rec {
>      ln -s ${nodejs}/bin/node $out
>    '';
>  
> +  passthru.tests = {
> +    inherit (nixosTests) openvscode-server;
> +  };

Argh ! Just did.
