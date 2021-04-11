From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 11 Apr 2021 14:56:39 +0000
Message-ID: <119132.rc611200781@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611200781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/js.nix b/pkgs/servers/mobilizon/js.nix
> @@ -0,0 +1,51 @@
> [...]
> +mkYarnPackage rec {
> +
> +  src = stdenv.mkDerivation {
> +    name = "mobilizon-js-src";
> +
> +    src = "${mobilizon.src}/js";
> +
> +    phases = [ "unpackPhase" "patchPhase" "installPhase" ];

```suggestion
```
