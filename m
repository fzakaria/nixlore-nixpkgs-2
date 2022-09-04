From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openturns: init at 1.19
Date: Sun, 04 Sep 2022 19:33:43 +0000
Message-ID: <188345.rc962359369@nixpkgs.nixlore.dev>
In-Reply-To: <188345.rc960136324@nixpkgs.nixlore.dev>
References: <188345@nixpkgs.nixlore.dev> <188345.rc960136324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188345#discussion_r962359369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openturns/default.nix b/pkgs/development/libraries/openturns/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "openturns";
> +  version = "1.19";
> +
> +  src = fetchFromGitHub {
> +    owner = "openturns";
> +    repo = "openturns";
> +    rev = "v1.19";

```suggestion
    rev = "v${version}";
```

it is not only better but a requirement
