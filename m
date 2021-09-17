From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Fri, 17 Sep 2021 01:22:44 +0000
Message-ID: <137555.rc710635511@nixpkgs.nixlore.dev>
In-Reply-To: <137555.patch.66e2632a641e@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev> <137555.patch.66e2632a641e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#discussion_r710635511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lineedit/default.nix b/pkgs/development/python-modules/lineedit/default.nix
> @@ -10,12 +10,16 @@ buildPythonPackage rec {
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "9HlUeRVONQrZz26L5q06ePEPiSuZZ1ry+BQPLYR/bz8=";
> +  src = fetchFromGitHub {
> +    owner = "randy3k";
> +    repo = pname;
> +    rev = "4262e9852aa50b09ff3f0569e1840b003ed00584";

```suggestion
    rev = "v${version}";
```
