From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 16:05:08 +0000
Message-ID: <212328.rc1085546905@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085149138@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085149138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085546905
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "debug"
> +    "profile"
> +    "release"
> +    "jit_release"
> +  ]);
> +in stdenvNoCC.mkDerivation {
> +  pname = "flutter-engine";
> +  inherit version;

Done
