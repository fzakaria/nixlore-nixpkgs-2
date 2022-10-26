From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: 0.pre+unstable=2021-08-30 -> unstable-2022-10-22
Date: Wed, 26 Oct 2022 00:21:14 +0000
Message-ID: <197698.rc1005089693@nixpkgs.nixlore.dev>
In-Reply-To: <197698.patch.2fd3f4515bad@nixpkgs.nixlore.dev>
References: <197698@nixpkgs.nixlore.dev> <197698.patch.2fd3f4515bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197698#discussion_r1005089693
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/uxn/default.nix b/pkgs/applications/emulators/uxn/default.nix
> @@ -38,7 +34,7 @@ stdenv.mkDerivation rec {
>  
>      install -d $out/bin/ $out/share/${pname}/
>  
> -    cp uxnasm uxncli uxnemu $out/bin/
> +    cp bin/uxnasm bin/uxncli bin/uxnemu $out/bin/
>      cp -r projects $out/share/${pname}/

```suggestion
    cp -r projects $out/share/uxn/
```
