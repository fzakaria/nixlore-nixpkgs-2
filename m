From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.iproute2mac: update to 1.3.0
Date: Mon, 11 Jan 2021 07:58:51 +0000
Message-ID: <109003.rc554862346@nixpkgs.nixlore.dev>
In-Reply-To: <109003.patch.42a492419ddc@nixpkgs.nixlore.dev>
References: <109003@nixpkgs.nixlore.dev> <109003.patch.42a492419ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109003#discussion_r554862346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/iproute2mac/default.nix b/pkgs/os-specific/darwin/iproute2mac/default.nix
> @@ -1,30 +1,29 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "brona";
> -    repo = "iproute2mac";
> -    rev = "v${version}";
> -    sha256 = "1n6la7blbxza2m79cpnywsavhzsdv4gzdxrkly4dppyidjg6jy1h";
> +  src = fetchurl {
> +    url = "https://github.com/brona/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://github.com/brona/iproute2mac/releases/download/v${version}/${pname}-${version}.tar.gz";
```

Otherwise you can't click on it.
