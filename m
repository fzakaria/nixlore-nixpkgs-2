From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add python-modules/re-wx 0.0.10
Date: Tue, 08 Aug 2023 17:23:12 +0000
Message-ID: <206829.rc1287438953@nixpkgs.nixlore.dev>
In-Reply-To: <206829.patch.8719deafec64@nixpkgs.nixlore.dev>
References: <206829@nixpkgs.nixlore.dev> <206829.patch.8719deafec64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206829#discussion_r1287438953
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/re-wx/default.nix b/pkgs/development/python-modules/re-wx/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +buildPythonPackage rec {
> +    pname = "re-wx";
> +    version = "0.0.10";
> +
> +    src = fetchPypi {
> +        inherit pname version;
> +        sha256 = "750d28e1987cb58ea580bee3b63178f5a1ee483a32682f95455628fe7429117e";

Please update this to the new hash format, on the form `hash = "sha256-xxx...";`
