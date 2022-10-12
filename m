From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hmm: Adds h-m-m.
Date: Wed, 12 Oct 2022 22:49:35 +0000
Message-ID: <191826.rc993956693@nixpkgs.nixlore.dev>
In-Reply-To: <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev> <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826#discussion_r993956693
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "h-m-m";
> +
> +  src = fetchFromGitHub {
> +    owner = "nadrad";
> +    repo = "h-m-m";
> +    rev = "ecf74433844e5542f78f64f8a79807818743adff";
> +    sha256 = "sha256-xxxxvT271ASEk1MFZQ/TPdIsDxbGZUCkde4nmKpVQCU=";

```suggestion
    sha256 = "sha256-k35xld5VA/IloE0EMTP6MpKUfhdSOk8zEtmA8j1ZWs0=";
```

```
error: hash mismatch in fixed-output derivation '/nix/store/1x33yqzz74ixzhw4yc5ci2ky6lwbk5il-source.drv':
         specified: sha256-xxxxvT271ASEk1MFZQ/TPdIsDxbGZUCkde4nmKpVQCU=
            got:    sha256-k35xld5VA/IloE0EMTP6MpKUfhdSOk8zEtmA8j1ZWs0=
```
