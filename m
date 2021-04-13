From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Tue, 13 Apr 2021 22:13:56 +0000
Message-ID: <119376.rc612809813@nixpkgs.nixlore.dev>
In-Reply-To: <119376.patch.eb2eb8f82380@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev> <119376.patch.eb2eb8f82380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#discussion_r612809813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -69,12 +69,6 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
>  
>    patches = [
>      ./fix-restart.patch
> -    (fetchpatch {

Please remove fetchpatch from inputs.
