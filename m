From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Thu, 24 Jun 2021 11:47:20 +0000
Message-ID: <126721.rc657873874@nixpkgs.nixlore.dev>
In-Reply-To: <126721.patch.aef22d773511@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.patch.aef22d773511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r657873874
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +buildDunePackage rec {
> +  pname = "dose3";
> +  version = "6.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "irill";
> +    repo = "dose3";
> +    rev = "8b3cc4285c96b97e379545a2b0718582d1d477cf";

```suggestion
    rev = version;
```
