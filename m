From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: unstable-2022-12-30 -> 2.1
Date: Tue, 13 Feb 2024 16:20:26 +0000
Message-ID: <256126.rc1488187415@nixpkgs.nixlore.dev>
In-Reply-To: <256126.patch.91414c639fe1@nixpkgs.nixlore.dev>
References: <256126@nixpkgs.nixlore.dev> <256126.patch.91414c639fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256126#discussion_r1488187415
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -1,34 +1,63 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "openmvg";
>      repo = "openmvg";
> -    rev = "e1bbfe801986cd7171f36443a1573b0f69f3702d";
> -    sha256 = "sha256-DngfmejNFw5pogTo7Ec5aUey2LUQIojvJybLmtCfvVY=";
> -    fetchSubmodules = true;
> +    rev = "v${version}";
> +    sha256 = "sha256-vG+tW9Gl/DAUL8DeY+rJVDJH/oMPH3XyZMUgzjtwFv0=";

```suggestion
    hash = "sha256-vG+tW9Gl/DAUL8DeY+rJVDJH/oMPH3XyZMUgzjtwFv0=";
```
