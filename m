From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2020.Q4.6 -> 2021.Q1.2
Date: Mon, 01 Feb 2021 11:24:46 +0000
Message-ID: <111533.rc567750117@nixpkgs.nixlore.dev>
In-Reply-To: <111533.patch.ef34d6175566@nixpkgs.nixlore.dev>
References: <111533@nixpkgs.nixlore.dev> <111533.patch.ef34d6175566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111533#discussion_r567750117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -21,13 +21,13 @@ let
> [...]
>    pname = "amdvlk";
> -  version = "2020.Q4.6";
> +  version = "2021.Q1.2";
>  
>    src = fetchRepoProject {
>      name = "${pname}-src";
>      manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
>      rev = "refs/tags/v-${version}";

```suggestion
  src = fetchFromnGitHub {
    owner = "GPUOpen-Drivers";
    repo = "AMDVLK";
    rev = "v-${version}";
```
