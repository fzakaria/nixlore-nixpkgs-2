From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 11:58:59 +0000
Message-ID: <104662.rc528652185@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528652185
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/meters_lv2/default.nix b/pkgs/applications/audio/meters_lv2/default.nix
> @@ -3,14 +3,14 @@
> [...]
>    # robtk submodule is pegged to this version
>    robtkVersion = "0.6.2";
>    robtkName = "robtk-${robtkVersion}";
>  
>    src = fetchurl {
> -    name = "${name}.tar.gz";
> +    name = "${pname}-${version}.tar.gz";
>      url = "https://github.com/x42/meters.lv2/archive/v${version}.tar.gz";

```suggestion
    url = "https://github.com/x42/${pname}/archive/v${version}.tar.gz";
```
