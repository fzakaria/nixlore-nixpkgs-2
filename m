From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_julia-mono:_0.044_=E2=86=92_0.046?=
Date: Tue, 22 Nov 2022 13:26:05 +0000
Message-ID: <202341.rc1029324680@nixpkgs.nixlore.dev>
In-Reply-To: <202341.patch.e9073ef08128@nixpkgs.nixlore.dev>
References: <202341@nixpkgs.nixlore.dev> <202341.patch.e9073ef08128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202341#discussion_r1029324680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/julia-mono/default.nix b/pkgs/data/fonts/julia-mono/default.nix
> @@ -1,17 +1,20 @@
> [...]
>  fetchzip {
>    name = "JuliaMono-ttf-${version}";
> +  stripRoot=false;
>    url = "https://github.com/cormullion/juliamono/releases/download/v${version}/JuliaMono-ttf.tar.gz";
> -  sha256 = "sha256-KCU1eOSEWjYh6kPda/iCtZUIWIq5lK79uUCLl2w7SEg=";
> +  sha256 = "sha256-b/GtdWdl1i9reFUn7r3U3Nzqrf4reFrUMXZ0nZuo3cU=";
>  
> +    # tar xf $downloadedFile -C $out/share/fonts/truetype --exclude=LICENSE

```suggestion
```
