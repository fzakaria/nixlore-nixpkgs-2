From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rot8: init at 0.1.5
Date: Mon, 04 Sep 2023 04:21:13 +0000
Message-ID: <253177.rc1314421879@nixpkgs.nixlore.dev>
In-Reply-To: <253177.rc1314315679@nixpkgs.nixlore.dev>
References: <253177@nixpkgs.nixlore.dev> <253177.rc1314315679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253177#discussion_r1314421879
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rot8/default.nix b/pkgs/tools/misc/rot8/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rot8";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "efernau";
> +    repo = pname;
> +    rev = "7ed926f6d94a999cd2cb702af9f3de0f566095b1";

this should work

```suggestion
    rev = "refs/tags/v${version}";
```
