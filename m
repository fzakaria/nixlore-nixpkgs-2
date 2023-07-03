From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kns: init @ 86502949c31432bd95895cfb26d1c5893c533d5c
Date: Mon, 03 Jul 2023 21:17:51 +0000
Message-ID: <193995.rc1251286959@nixpkgs.nixlore.dev>
In-Reply-To: <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev> <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995#discussion_r1251286959
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "kns";
> +  version = "unstable-2022-03-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "blendle";
> +    repo = pname;
> +    rev = "adddff3690d6bde62844e68e0edf304023927a9b";
> +    sha256 = "sha256-zcJaH+Uyc/rCDRlQi+lSKaG7z4VWlNZ13klDnvL3Jgc=";

```suggestion
  pname = "kns";
  version = "unstable-2022-04-25";

  src = fetchFromGitHub {
    owner = "blendle";
    repo = pname;
    rev = "86502949c31432bd95895cfb26d1c5893c533d5c";
    sha256 = "sha256-8AR/fEKPAfiKCZrp/AyJo3Ic8dH7SfncYZSdQA2GywQ=";
```
