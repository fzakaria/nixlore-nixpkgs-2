From: "sayanarijit" <sayanarijit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jf: init at 0.2.2
Date: Tue, 16 May 2023 10:54:05 +0000
Message-ID: <231809.rc1194984552@nixpkgs.nixlore.dev>
In-Reply-To: <231809.rc1194961580@nixpkgs.nixlore.dev>
References: <231809@nixpkgs.nixlore.dev> <231809.rc1194961580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231809#discussion_r1194984552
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

There are many packages with `repo = pname`... Any particular reason not to use `pname`?
