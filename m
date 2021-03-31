From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 21:48:07 +0000
Message-ID: <118172.rc605242380@nixpkgs.nixlore.dev>
In-Reply-To: <118172@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605242380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/entr/default.nix b/pkgs/tools/misc/entr/default.nix
> @@ -28,5 +28,6 @@ stdenv.mkDerivation rec {
>      license = licenses.isc;
>      platforms = platforms.all;
>      maintainers = with maintainers; [ pSub synthetica ];
> +    changelog = "https://raw.githubusercontent.com/eradman/entr/4.7/NEWS";

```suggestion
```
this is already defined.
