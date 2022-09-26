From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add readstat and pyreadstat
Date: Mon, 26 Sep 2022 21:07:15 +0000
Message-ID: <192277.rc980504950@nixpkgs.nixlore.dev>
In-Reply-To: <192277.patch.f5355f8a3814@nixpkgs.nixlore.dev>
References: <192277@nixpkgs.nixlore.dev> <192277.patch.f5355f8a3814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192277#discussion_r980504950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyreadstat/default.nix b/pkgs/development/python-modules/pyreadstat/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pyreadstat";
> +  version = "v1.1.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "Roche";
> +    repo = "pyreadstat";
> +    rev = version;

```suggestion
  version = "1.1.9";

  src = fetchFromGitHub {
    owner = "Roche";
    repo = "pyreadstat";
    rev = "v${version}";
```
