From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Tue, 23 Aug 2022 09:33:29 +0000
Message-ID: <185858.rc952382799@nixpkgs.nixlore.dev>
In-Reply-To: <185858.patch.1e2b2255d778@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.patch.1e2b2255d778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r952382799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fancypp/default.nix b/pkgs/development/libraries/fancypp/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fancypp";
> +  version = "2021-04-08";

```suggestion
  version = "unstable-2021-04-08";
```
