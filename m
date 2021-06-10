From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfsprogs: init at 2021.05.07
Date: Thu, 10 Jun 2021 11:59:51 +0000
Message-ID: <126394.rc649114791@nixpkgs.nixlore.dev>
In-Reply-To: <126394.patch.5d06ef0e1ece@nixpkgs.nixlore.dev>
References: <126394@nixpkgs.nixlore.dev> <126394.patch.5d06ef0e1ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126394#discussion_r649114791
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/apfsprogs/default.nix b/pkgs/tools/filesystems/apfsprogs/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "apfsprogs-unstable";
> +  version = "2021.05.07";

I would like to suggest to move `unstable` to `version`. No need to touch `pname` if the package is updated.

```suggestion
  pname = "apfsprogs";
  version = "unstable-2021-05-07";
```

see https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
