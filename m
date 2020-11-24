From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.openscad-kak: init at unstable-2020-11-16
Date: Tue, 24 Nov 2020 13:40:37 +0000
Message-ID: <103969.rc529552242@nixpkgs.nixlore.dev>
In-Reply-To: <103969.rc527822065@nixpkgs.nixlore.dev>
References: <103969@nixpkgs.nixlore.dev> <103969.rc527822065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103969#discussion_r529552242
X-GitHub-Login: eraserhd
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

The way I had it appears to be more common (but not always the case):

```
jfelice@C02CW0J5ML87 nixpkgs (415130beb4b)
$ git grep 'version = "unstable-' |wc -l
     347

jfelice@C02CW0J5ML87 nixpkgs (415130beb4b)
$ git grep 'pname = .*-unstable"' |wc -l
     120

```
