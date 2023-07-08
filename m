From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Sat, 08 Jul 2023 15:13:17 +0000
Message-ID: <212328.rc1257293189@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1257097281@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1257097281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1257293189
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,346 @@
> [...]
> +      sys.exit(main())
> +  '';
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "flutter-engine";
> +  inherit version;
> +
> +  src = stdenvNoCC.mkDerivation {

Done
