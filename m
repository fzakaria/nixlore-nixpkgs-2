From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-gaps: use pname and version, fetchFromGitHub, cleanup
Date: Sat, 22 May 2021 14:49:28 +0000
Message-ID: <124036.rc637412718@nixpkgs.nixlore.dev>
In-Reply-To: <124036.patch.dc50511ad1a3@nixpkgs.nixlore.dev>
References: <124036@nixpkgs.nixlore.dev> <124036.patch.dc50511ad1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124036#discussion_r637412718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/gaps.nix b/pkgs/applications/window-managers/i3/gaps.nix
> @@ -1,13 +1,14 @@
> [...]
>    version = "4.19.1";
>  
> -  src = fetchurl {
> -    url = "https://github.com/Airblader/i3/releases/download/${version}/i3-${version}.tar.xz";
> -    sha256 = "sha256-+yZ4Pc7zPZfwgBKbjQsrlXxIaxJBmIdE47lljx8FZG0=";
> +  src = fetchFromGitHub {
> +    owner = "Airblader";
> +    repo = pname;

```suggestion
    repo = "i3";
```
