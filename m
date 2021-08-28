From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2021-03 -> 2021-06
Date: Sat, 28 Aug 2021 00:07:31 +0000
Message-ID: <135919.rc697772233@nixpkgs.nixlore.dev>
In-Reply-To: <135919.patch.07d6a1a78c7d@nixpkgs.nixlore.dev>
References: <135919@nixpkgs.nixlore.dev> <135919.patch.07d6a1a78c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135919#discussion_r697772233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -248,12 +248,12 @@ rec {
> [...]
> -    version = "10.2.0";
> +    version = "10.3.2";
>  
>      src = fetchzip {
>        stripRoot = false;
> -      url = "https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/tools/cdt/releases/10.2/${name}/${name}.zip";
> -      sha256 = "1r30cbpbzw3dfcsn54p6sqip86dqhydhsppjgaz60b6z138vzx49";
> +      url = "https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/tools/cdt/releases/10.3/${name}/${name}.zip";

```suggestion
      url = "https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/tools/cdt/releases/${lib.versions.majorMinor version}/${name}/${name}.zip";
```
