From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 04 Jun 2020 22:35:07 +0000
Message-ID: <89493.rc435589340@nixpkgs.nixlore.dev>
In-Reply-To: <89493.patch.0bdbba1beedb@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.patch.0bdbba1beedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r435589340
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "wait-for-it";

```suggestion
  pname = "wait-for-it";
  version = "unstable-2020-02-05";
```

see https://nixos.org/nixpkgs/manual/#sec-package-naming
