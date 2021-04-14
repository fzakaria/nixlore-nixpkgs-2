From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages update
Date: Wed, 14 Apr 2021 08:15:45 +0000
Message-ID: <118134.rc613035086@nixpkgs.nixlore.dev>
In-Reply-To: <118134.patch.52d06e936115@nixpkgs.nixlore.dev>
References: <118134@nixpkgs.nixlore.dev> <118134.patch.52d06e936115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118134#discussion_r613035086
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ITree/default.nix b/pkgs/development/coq-modules/ITree/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, mkCoqDerivation, coq, version ? null , paco, coq-ext-lib }:
> +
> +with lib; mkCoqDerivation rec {
> +  pname = "InteractionTrees";

```suggestion
  pname = "ITree";
```
