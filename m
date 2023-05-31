From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: 2.7.0 -> 2.8.0
Date: Wed, 31 May 2023 19:54:29 +0000
Message-ID: <233994.rc1212241463@nixpkgs.nixlore.dev>
In-Reply-To: <233994.patch.16fc230080db@nixpkgs.nixlore.dev>
References: <233994@nixpkgs.nixlore.dev> <233994.patch.16fc230080db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233994#discussion_r1212241463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/pyrosimple/default.nix b/pkgs/applications/networking/p2p/pyrosimple/default.nix
> @@ -24,14 +26,27 @@
> [...]
>  
>  let
> -  pname = "pyrosimple";
> -  version = "2.7.0";
> + pname = "pyrosimple";
> + version = "2.8.0";
> +in buildPythonPackage {
> +  inherit pname version;

```suggestion
buildPythonPackage rec {
  pname = "pyrosimple";
  version = "2.8.0";
```
