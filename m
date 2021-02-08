From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Mon, 08 Feb 2021 23:15:08 +0000
Message-ID: <108750.rc572444713@nixpkgs.nixlore.dev>
In-Reply-To: <108750.patch.b65937c8c492@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.patch.b65937c8c492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r572444713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -77,10 +67,10 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
> -    description = "An orthodox file manager";
> +    description = "Linux port of FAR Manager v2, a program for managing files and archives in Windows operating systems";
>      homepage = "https://github.com/elfmz/far2l";
> -    license = licenses.gpl2;
> -    maintainers = [ maintainers.volth ];
> +    license = licenses.gpl2Plus; # NOTE: might change in far2l repo soon, check next time
> +    maintainers = [ maintainers.volth maintainers.hypersw ];

```suggestion
    maintainers = with maintainers; [ volth hypersw ];
```
