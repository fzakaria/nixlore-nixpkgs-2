From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.openscad-kak: init at unstable-2020-11-16
Date: Fri, 20 Nov 2020 16:49:29 +0000
Message-ID: <103969.rc527822065@nixpkgs.nixlore.dev>
In-Reply-To: <103969.patch.08a6eed6240e@nixpkgs.nixlore.dev>
References: <103969@nixpkgs.nixlore.dev> <103969.patch.08a6eed6240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103969#discussion_r527822065
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/openscad.kak.nix b/pkgs/applications/editors/kakoune/plugins/openscad.kak.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  name = "openscad.kak";
> +  version = "unstable-2020-11-16";

If I get it right https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

It should be:
```nix
    pname = "openscad.kak-unstable";
    version = "2020-11-16";
```
