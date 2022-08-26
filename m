From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pbkdf: 1.1.0 -> 1.2.0
Date: Fri, 26 Aug 2022 13:03:44 +0000
Message-ID: <180725.rc956021325@nixpkgs.nixlore.dev>
In-Reply-To: <180725.rc916928970@nixpkgs.nixlore.dev>
References: <180725@nixpkgs.nixlore.dev> <180725.rc916928970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180725#discussion_r956021325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pbkdf/default.nix b/pkgs/development/ocaml-modules/pbkdf/default.nix
> @@ -12,12 +12,13 @@ buildDunePackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "abeaumont";
> -    repo = "ocaml-pbkdf";
> +    repo = "ocaml-${pname}";
>      rev = version;
>      sha256 = "sha256-dGi4Vw+7VBpK/NpJ6zdpogm+E6G/oJovXCksJBSmqjI=";
>    };

Yeah, this is a noop change which should be reverted since we never directly fetch the auto generated github archives.
