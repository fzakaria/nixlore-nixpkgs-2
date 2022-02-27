From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquosctl: init at unstable-2014-04-06
Date: Sun, 27 Feb 2022 20:29:15 +0000
Message-ID: <162086.rc815487925@nixpkgs.nixlore.dev>
In-Reply-To: <162086.patch.b3bb79b6b174@nixpkgs.nixlore.dev>
References: <162086@nixpkgs.nixlore.dev> <162086.patch.b3bb79b6b174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162086#discussion_r815487925
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aquosctl/default.nix b/pkgs/tools/misc/aquosctl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +let
> +  pname = "aquosctl";
> +in
> +stdenv.mkDerivation {
> +  inherit pname;
> +  version = "unstable-2014-04-06";

```suggestion
stdenv.mkDerivation rec {
  pname = "aquosctl";
  version = "unstable-2014-04-06";
```
