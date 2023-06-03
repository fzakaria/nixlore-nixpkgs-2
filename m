From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: init at 0.0.8
Date: Sat, 03 Jun 2023 22:30:57 +0000
Message-ID: <235272.rc1215891971@nixpkgs.nixlore.dev>
In-Reply-To: <235272.rc1214731921@nixpkgs.nixlore.dev>
References: <235272@nixpkgs.nixlore.dev> <235272.rc1214731921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235272#discussion_r1215891971
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comodoro/default.nix b/pkgs/applications/misc/comodoro/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "comodoro";
> +  version = "0.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "soywod";
> +    repo = pname;

Done :heavy_check_mark:
