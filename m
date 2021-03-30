From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.odd-order: init at 1.12.0
Date: Tue, 30 Mar 2021 17:43:53 +0000
Message-ID: <118028.rc604306087@nixpkgs.nixlore.dev>
In-Reply-To: <118028.patch.751155a2a95d@nixpkgs.nixlore.dev>
References: <118028@nixpkgs.nixlore.dev> <118028.patch.751155a2a95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118028#discussion_r604306087
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/odd-order/default.nix b/pkgs/development/coq-modules/odd-order/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, mkCoqDerivation, coq, mathcomp, version ? null }:

```suggestion
{ lib, mkCoqDerivation, mathcomp, version ? null }:
```

The `coq` parameter is not used.
