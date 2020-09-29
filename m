From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paco: init at 1.0
Date: Tue, 29 Sep 2020 13:01:45 +0000
Message-ID: <98946.rc496697231@nixpkgs.nixlore.dev>
In-Reply-To: <98946.patch.2dc68c3e768d@nixpkgs.nixlore.dev>
References: <98946@nixpkgs.nixlore.dev> <98946.patch.2dc68c3e768d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98946#discussion_r496697231
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/paco/default.nix b/pkgs/development/compilers/paco/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "paco";

```suggestion
  pname = "paco";
```
