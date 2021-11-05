From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 05 Nov 2021 14:34:35 +0000
Message-ID: <141883.rc743714524@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r743714524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma/default.nix b/pkgs/tools/misc/qarma/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +mkDerivation rec {
> +  pname = "qarma";
> +  version = "2021-10-05";
> +
> +  src = fetchFromGitHub {
> +    name = "${pname}-${version}-source";

```suggestion
```
