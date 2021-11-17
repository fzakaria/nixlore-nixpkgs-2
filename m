From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ueforth: init
Date: Wed, 17 Nov 2021 04:24:33 +0000
Message-ID: <146235.rc750871917@nixpkgs.nixlore.dev>
In-Reply-To: <146235.patch.e680e4d44041@nixpkgs.nixlore.dev>
References: <146235@nixpkgs.nixlore.dev> <146235.patch.e680e4d44041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146235#discussion_r750871917
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ueforth/default.nix b/pkgs/development/interpreters/ueforth/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  REVISION = "830e6b40d7d3a4c67302c65359c4989e2ff5a5de";
> +in stdenv.mkDerivation {
> +  name = "ueforth";
> +  inherit REVISION;
> +  src = fetchFromGitHub {
> +    owner = "flagxor";
> +    repo = "eforth";
> +    rev = REVISION;

```suggestion
    rev = "830e6b40d7d3a4c67302c65359c4989e2ff5a5de";
```
