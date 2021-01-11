From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinnwand, steck: update
Date: Mon, 11 Jan 2021 07:18:26 +0000
Message-ID: <108998.rc554827880@nixpkgs.nixlore.dev>
In-Reply-To: <108998.patch.a2e741bd3802@nixpkgs.nixlore.dev>
References: <108998@nixpkgs.nixlore.dev> <108998.patch.a2e741bd3802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108998#discussion_r554827880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pinnwand/default.nix b/pkgs/servers/pinnwand/default.nix
> @@ -37,19 +37,7 @@ in with python.pkgs; buildPythonApplication rec {
> [...]
> -
> -  checkPhase = ''
> -    pytest
> -  '';
> -
> -  patches = [
> -    # Use poetry-core instead of poetry. Fixed in 1.2.3
> -    (fetchpatch {

Please remove fetchPatch from inputs.
