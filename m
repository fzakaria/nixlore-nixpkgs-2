From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.5.2 -> 2.6.0
Date: Wed, 21 Jun 2023 10:17:10 +0000
Message-ID: <238921.rc1236754324@nixpkgs.nixlore.dev>
In-Reply-To: <238921.patch.0e724ac89f3d@nixpkgs.nixlore.dev>
References: <238921@nixpkgs.nixlore.dev> <238921.patch.0e724ac89f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238921#discussion_r1236754324
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -150,7 +165,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "prusa3d";
>      repo = "PrusaSlicer";
> -    sha256 = "sha256-oQRBVAbA2wOYZkQiYIgbd3UcKAkXjnNXo6gB5QbPDAs=";
> +    sha256 = "sha256-6AZdwNcgddHePyB0bNS7xGmpz38uzhAwUxgo48OQLuU=";

```suggestion
    hash = "sha256-6AZdwNcgddHePyB0bNS7xGmpz38uzhAwUxgo48OQLuU=";
```
