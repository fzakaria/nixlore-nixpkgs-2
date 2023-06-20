From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystalline: init at 0.9.0
Date: Tue, 20 Jun 2023 17:54:49 +0000
Message-ID: <238775.rc1235621944@nixpkgs.nixlore.dev>
In-Reply-To: <238775.rc1235447008@nixpkgs.nixlore.dev>
References: <238775@nixpkgs.nixlore.dev> <238775.rc1235447008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238775#discussion_r1235621944
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +crystal.buildCrystalPackage rec {
> +  pname = "crystalline";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "elbywan";
> +    repo = "crystalline";
> +    rev = "v${version}";

I wasn't able to figure out how to use `finalAttrs` with `crystal.buildCrystalPackage` so I used let / in.
