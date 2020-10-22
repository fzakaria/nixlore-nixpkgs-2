From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] among-sus: init at 2020-10-22
Date: Thu, 22 Oct 2020 23:52:19 +0000
Message-ID: <101384.rc510519152@nixpkgs.nixlore.dev>
In-Reply-To: <101384.patch.76cd5444557b@nixpkgs.nixlore.dev>
References: <101384@nixpkgs.nixlore.dev> <101384.patch.76cd5444557b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101384#discussion_r510519152
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/among-sus/default.nix b/pkgs/games/among-sus/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, port ? "1234" }:
> +
> +stdenv.mkDerivation {
> +  pname = "among-sus";

From the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming): `If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".`

```suggestion
  pname = "among-sus-unstable";
```
