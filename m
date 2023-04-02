From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu_scripts: init at unstable-2023-03-16
Date: Sun, 02 Apr 2023 18:24:40 +0000
Message-ID: <221649.rc1155355156@nixpkgs.nixlore.dev>
In-Reply-To: <221649.patch.2707d0e3c827@nixpkgs.nixlore.dev>
References: <221649@nixpkgs.nixlore.dev> <221649.patch.2707d0e3c827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221649#discussion_r1155355156
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/nu_scripts/default.nix b/pkgs/shells/nushell/nu_scripts/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
{ lib
, stdenvNoCC
, fetchFromGitHub
}:

stdenvNoCC.mkDerivation rec {
```
