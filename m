From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: init at 1.2.0
Date: Wed, 28 Oct 2020 15:51:13 +0000
Message-ID: <101945.rc513557071@nixpkgs.nixlore.dev>
In-Reply-To: <101945.patch.069e485c189e@nixpkgs.nixlore.dev>
References: <101945@nixpkgs.nixlore.dev> <101945.patch.069e485c189e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101945#discussion_r513557071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/OSCAR/default.nix b/pkgs/applications/misc/OSCAR/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, mkDerivation, fetchFromGitLab, qmake, qtbase, qttools, qtserialport, libGLU }:
> +let version = "1.2.0";
> + in
> +mkDerivation {
> +  name = "OSCAR-${version}";
> +  src = fetchFromGitLab {

```suggestion
  name = "OSCAR-${version}";

  src = fetchFromGitLab {
```
