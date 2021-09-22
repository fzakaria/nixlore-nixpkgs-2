From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 12:39:18 +0000
Message-ID: <138080.rc713898293@nixpkgs.nixlore.dev>
In-Reply-To: <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713898293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/yallback/default.nix b/pkgs/development/tools/analysis/yallback/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, coreutils
> +, bashInteractive
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "unset";
> +  pname = "yallback";
> +  src = fetchFromGitHub {

```suggestion
  pname = "yallback";
  version = "unstable-XXXX-XX-XX";

  src = fetchFromGitHub {
```
Please fill in the unstable-XXXX-XX-XX. Maybe you could also do git tags.
