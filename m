From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: 0.11.2 -> 1.0.2
Date: Mon, 30 Jan 2023 14:36:34 +0000
Message-ID: <203236.rc1090707373@nixpkgs.nixlore.dev>
In-Reply-To: <203236.patch.12db8314d734@nixpkgs.nixlore.dev>
References: <203236@nixpkgs.nixlore.dev> <203236.patch.12db8314d734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203236#discussion_r1090707373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -20,31 +20,13 @@ python3.pkgs.buildPythonApplication rec {
>        pyinotify
>      ];
>  
> -  patches = [
> -    # remove references to use_2to3, for setuptools>=58
> -    # has been merged into master, remove next release
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
