From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Thu, 07 Apr 2022 13:36:41 +0000
Message-ID: <147036.rc845145133@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.ea39bd5ffbcc@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.ea39bd5ffbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r845145133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uri-template/default.nix b/pkgs/development/python-modules/uri-template/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "uri-template";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "plinss";
> +    repo = "uri_template";
> +    rev = "v1.2.0";

```suggestion
    rev = "v${version}";
```
please double check that version is used in all packages.
