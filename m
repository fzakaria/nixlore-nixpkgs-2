From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Tue, 14 Feb 2023 12:43:01 +0000
Message-ID: <210866.rc1105769542@nixpkgs.nixlore.dev>
In-Reply-To: <210866.patch.c98d09461e37@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.patch.c98d09461e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1105769542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "colorless";
> +  version = "109";
> +
> +  src = fetchurl {
> +    url = "http://software.kimmo.suominen.com/${pname}-${version}.tar.gz";

```suggestion
    url = "https://software.kimmo.suominen.com/${pname}-${version}.tar.gz";
```
