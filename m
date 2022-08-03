From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flare-floss: 1.7.0 -> 2.0.0
Date: Wed, 03 Aug 2022 22:20:46 +0000
Message-ID: <182814.rc937184231@nixpkgs.nixlore.dev>
In-Reply-To: <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev> <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814#discussion_r937184231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/flare-floss/default.nix b/pkgs/tools/security/flare-floss/default.nix
> @@ -2,44 +2,73 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "fireeye";
> +    owner = "mandiant";
>      repo = "flare-floss";
>      rev = "v${version}";
> -    sha256 = "GMOA1+qM2A/Qw33kOTIINEvjsfqjWQWBXHNemh3IK8w=";
> +    sha256 = "sha256-V4OWYcISyRdjf8x93B6h2hJwRgmRmk32hr8TrgRDu8Q=";
> +    fetchSubmodules = true; # for tests

```suggestion
    fetchSubmodules = true; # for tests
    sha256 = "sha256-V4OWYcISyRdjf8x93B6h2hJwRgmRmk32hr8TrgRDu8Q=";
```
