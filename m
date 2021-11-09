From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pynut2: init at 2.1.2
Date: Tue, 09 Nov 2021 20:32:11 +0000
Message-ID: <145204.rc746006171@nixpkgs.nixlore.dev>
In-Reply-To: <145204.patch.5de528e88866@nixpkgs.nixlore.dev>
References: <145204@nixpkgs.nixlore.dev> <145204.patch.5de528e88866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145204#discussion_r746006171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynut2/default.nix b/pkgs/development/python-modules/pynut2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pynut2";
> +  version = "2.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mezz64";
> +    repo = "python-nut2";
> +    rev = "${version}";

```suggestion
    rev = version;
```
