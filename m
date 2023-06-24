From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sat, 24 Jun 2023 00:28:48 +0000
Message-ID: <225513.rc1240540738@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1235017201@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1235017201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1240540738
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/depot.nix b/pkgs/development/julia-modules/depot.nix
> @@ -15,7 +17,7 @@
>  }:
>  
>  runCommand "julia-depot" {
> -    buildInputs = [curl julia (python3.withPackages (ps: with ps; [pyyaml]))] ++ extraLibs;
> +    buildInputs = [curl git julia (python3.withPackages (ps: with ps; [pyyaml]))] ++ extraLibs;

Yes, fixed!
