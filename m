From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_josm:_17702_=E2=86=92_17833?=
Date: Fri, 30 Apr 2021 01:45:18 +0000
Message-ID: <121038.rc623530912@nixpkgs.nixlore.dev>
In-Reply-To: <121038.patch.352bc1f2699f@nixpkgs.nixlore.dev>
References: <121038@nixpkgs.nixlore.dev> <121038.patch.352bc1f2699f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121038#discussion_r623530912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/josm/default.nix b/pkgs/applications/misc/josm/default.nix
> @@ -1,31 +1,33 @@
> [...]
>  
>    dontUnpack = true;
>  
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = lib.optionals (!stdenv.isDarwin) [ jre ];
>  
> +  extraJavaOpts = "-Djosm.restart=true -Djava.net.useSystemProxies=true";
> +

```suggestion
```
