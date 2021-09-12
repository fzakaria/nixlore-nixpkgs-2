From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduke32: implement proper macOS support
Date: Sun, 12 Sep 2021 12:13:39 +0000
Message-ID: <137447.rc706828469@nixpkgs.nixlore.dev>
In-Reply-To: <137447.patch.acdec49e965b@nixpkgs.nixlore.dev>
References: <137447@nixpkgs.nixlore.dev> <137447.patch.acdec49e965b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137447#discussion_r706828469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
> @@ -53,23 +74,33 @@ in stdenv.mkDerivation rec {
>  
>      install -Dm755 -t $out/bin eduke32 mapster32
>  
> +    runHook postInstall

```suggestion
```
We don't want to run them twice.
