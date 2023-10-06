From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps4: Init at 4.0.4
Date: Fri, 06 Oct 2023 12:03:39 +0000
Message-ID: <256065.rc1348631440@nixpkgs.nixlore.dev>
In-Reply-To: <256065.patch.e5ee2e443b79@nixpkgs.nixlore.dev>
References: <256065@nixpkgs.nixlore.dev> <256065.patch.e5ee2e443b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256065#discussion_r1348631440
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/4.nix b/pkgs/os-specific/linux/procps-ng/4.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "procps";
> +  version = "4.0.4";
> +
> +  # The project's releases are on SF, but git repo on gitlab.
> +  src = fetchurl {
> +    url = "mirror://sourceforge/procps-ng/procps-ng-${version}.tar.xz";
> +    sha256 = "sha256-IocNb+skeK22F85PCaeHrdry0mDFqKp7F9iJqWLF5C4=";

```suggestion
    hash = "sha256-IocNb+skeK22F85PCaeHrdry0mDFqKp7F9iJqWLF5C4=";
```
