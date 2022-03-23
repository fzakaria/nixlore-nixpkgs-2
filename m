From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.4.0 -> 2.4.1
Date: Wed, 23 Mar 2022 01:41:25 +0000
Message-ID: <163933.rc832764800@nixpkgs.nixlore.dev>
In-Reply-To: <163933.patch.6a9863aa68a7@nixpkgs.nixlore.dev>
References: <163933@nixpkgs.nixlore.dev> <163933.patch.6a9863aa68a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163933#discussion_r832764800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "prusa3d";
>      repo = "PrusaSlicer";
> -    sha256 = "1mb7v0khrmsgy3inmh4mjn709jlhx422kvbnrhsqziph2wwak9bz";
> +    sha256 = "4L/x8cMQee3n20iyWEiXd62NtA6BYM1SHkCn8ZlDNWA=";

```suggestion
    sha256 = "sha256-4L/x8cMQee3n20iyWEiXd62NtA6BYM1SHkCn8ZlDNWA=";
```
