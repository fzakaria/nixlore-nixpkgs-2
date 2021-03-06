From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passphrase2pgp: init at 1.1.0
Date: Sat, 06 Mar 2021 17:52:38 +0000
Message-ID: <115263.rc588910411@nixpkgs.nixlore.dev>
In-Reply-To: <115263.patch.d7cf422f7ece@nixpkgs.nixlore.dev>
References: <115263@nixpkgs.nixlore.dev> <115263.patch.d7cf422f7ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115263#discussion_r588910411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passphrase2pgp/default.nix b/pkgs/tools/security/passphrase2pgp/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, pandoc, buildGoModule, fetchFromGitHub }:
> +buildGoModule rec {
> +  pname = "passphrase2pgp";
> +  version = "1.1.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "1.1.0";

  src = fetchFromGitHub {
```
