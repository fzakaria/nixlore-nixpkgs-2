From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zalgo: init at unstable-2020-08-26
Date: Thu, 22 Oct 2020 23:38:18 +0000
Message-ID: <101428.rc510515450@nixpkgs.nixlore.dev>
In-Reply-To: <101428.patch.383bd9f62f56@nixpkgs.nixlore.dev>
References: <101428@nixpkgs.nixlore.dev> <101428.patch.383bd9f62f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101428#discussion_r510515450
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zalgo/default.nix b/pkgs/tools/misc/zalgo/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zalgo";
> +  version = "6aa1f66";

From the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming): `If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".`

```suggestion
  pname = "zalgo-unstable";
  version = "2020-08-26";
```
