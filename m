From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.identify: 1.6.1 -> 2.2.10
Date: Mon, 05 Jul 2021 23:56:37 +0000
Message-ID: <128938.rc664159488@nixpkgs.nixlore.dev>
In-Reply-To: <128938.patch.270c54df09e7@nixpkgs.nixlore.dev>
References: <128938@nixpkgs.nixlore.dev> <128938.patch.270c54df09e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128938#discussion_r664159488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/editdistance-s/default.nix b/pkgs/development/python-modules/editdistance-s/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "editdistance-s";
> +  version = "1.0.0";
> +
> +
> +  src = fetchFromGitHub {

```suggestion
  version = "1.0.0";

  src = fetchFromGitHub {
```
