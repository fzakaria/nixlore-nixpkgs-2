From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osx-cpu-temp: Init at 1.0
Date: Mon, 07 Dec 2020 19:03:33 +0000
Message-ID: <105938.rc537754488@nixpkgs.nixlore.dev>
In-Reply-To: <105938.patch.9fbe8cc64b0b@nixpkgs.nixlore.dev>
References: <105938@nixpkgs.nixlore.dev> <105938.patch.9fbe8cc64b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105938#discussion_r537754488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/osx-cpu-temp/default.nix b/pkgs/os-specific/darwin/osx-cpu-temp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "osx-cpu-temp";
> +  version = "unstable-2020-12-04";
> +
> +  src = fetchFromGitHub rec {
> +    name = "${pname}-source";

```suggestion
    name = "osx-cpu-temp-source";
```
