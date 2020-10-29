From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: init at 1.2.0
Date: Thu, 29 Oct 2020 04:49:19 +0000
Message-ID: <101945.rc513966526@nixpkgs.nixlore.dev>
In-Reply-To: <101945.rc513557071@nixpkgs.nixlore.dev>
References: <101945@nixpkgs.nixlore.dev> <101945.rc513557071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101945#discussion_r513966526
X-GitHub-Login: roconnor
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

Done.
