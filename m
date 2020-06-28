From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdl-dump: init at unstable-2020-02-05
Date: Sun, 28 Jun 2020 18:08:47 +0000
Message-ID: <91714.rc446680500@nixpkgs.nixlore.dev>
In-Reply-To: <91714.patch.fd2c8f40e359@nixpkgs.nixlore.dev>
References: <91714@nixpkgs.nixlore.dev> <91714.patch.fd2c8f40e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91714#discussion_r446680500
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hdl-dump/default.nix b/pkgs/tools/filesystems/hdl-dump/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  version = "2020-02-05";

```suggestion
  version = "unstable-2020-02-05";
```

From the [nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-package-naming):
`If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".`
