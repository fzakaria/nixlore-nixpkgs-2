From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Fri, 22 Jul 2022 22:21:06 +0000
Message-ID: <182405.rc928023199@nixpkgs.nixlore.dev>
In-Reply-To: <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928023199
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, gtk4, sqlite }:
> +stdenv.mkDerivation rec {
> +  pname = "Furtherance";
> +  version = "1.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lakoliu";
> +    repo = pname;

If the canonical repository name has an uppercase in it, though, we should probably use that.

```suggestion
    repo = "Furtherance";
```
