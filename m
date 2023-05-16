From: "sayanarijit" <sayanarijit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jf: init at 0.2.2
Date: Tue, 16 May 2023 15:02:33 +0000
Message-ID: <231809.rc1195308362@nixpkgs.nixlore.dev>
In-Reply-To: <231809.rc1194961580@nixpkgs.nixlore.dev>
References: <231809@nixpkgs.nixlore.dev> <231809.rc1194961580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231809#discussion_r1195308362
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jf/default.nix b/pkgs/development/tools/jf/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "jf";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sayanarijit";
> +    repo = pname;

Thanks for the explanation.
