From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Fri, 12 Mar 2021 20:43:13 +0000
Message-ID: <116067.rc593438647@nixpkgs.nixlore.dev>
In-Reply-To: <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r593438647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +let
> +  baseName = "empty";
> +  rev = "6e81f477dba6c2f9086da70b02abec71b64fb16e";
> +  baseVersion = "0.6.21b";
> +  version = baseVersion + "+1-git-" + (builtins.substring 0 7 rev);
> +  name = baseName + "-" + version;
> +in stdenv.mkDerivation {
> +  inherit name;

```suggestion
  inherit pname version;
```
