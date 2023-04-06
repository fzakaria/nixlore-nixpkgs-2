From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Thu, 06 Apr 2023 20:35:30 +0000
Message-ID: <225044.rc1160236779@nixpkgs.nixlore.dev>
In-Reply-To: <225044.r1375539003@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.r1375539003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1160236779
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage.nix b/pkgs/development/ocaml-modules/janestreet/janePackage.nix
> @@ -5,7 +5,7 @@
>  buildDunePackage (args // {
>    inherit version buildInputs;
>  
> -  useDune2 = false;
> +  duneVersion = "1";

The sed invocation is correct.
