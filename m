From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swc: init at 0.91.19
Date: Sun, 01 Jan 2023 00:38:19 +0000
Message-ID: <205420.rc1059691853@nixpkgs.nixlore.dev>
In-Reply-To: <205420.rc1059667622@nixpkgs.nixlore.dev>
References: <205420@nixpkgs.nixlore.dev> <205420.rc1059667622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205420#discussion_r1059691853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swc/default.nix b/pkgs/development/tools/swc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +rustPlatform.buildRustPackage {
> +  name = "swc";
> +  src = fetchCrate {
> +    version = "0.91.11";
> +    pname = "swc_cli";
> +    sha256 = "sha256-vTmkuiMmvydLzMy+Qa0WST1mKSm2lFbG940VfKEeRI4=";
> +  };

and please inherit version
