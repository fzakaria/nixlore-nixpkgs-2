From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: 0.3.0 -> 0.4.0
Date: Fri, 28 Jan 2022 13:35:41 +0000
Message-ID: <157065.rc794507958@nixpkgs.nixlore.dev>
In-Reply-To: <157065.patch.eaf9d8f5986a@nixpkgs.nixlore.dev>
References: <157065@nixpkgs.nixlore.dev> <157065.patch.eaf9d8f5986a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157065#discussion_r794507958
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/labwc/default.nix b/pkgs/applications/window-managers/labwc/default.nix
> @@ -21,13 +21,13 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "johanmalm";
> +    owner = "labwc";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-v8LGiQG/n1IXeVMPWyiP9MgZzZLW78JftvxnRVTswaM=";
> +    sha256 = "18vdmchkn7krm7c25cp80ispfc3gcg3559y8pdwyni6l3q6xbn1v";

```suggestion
    hash = "sha256-O9jVDR7UROt5u8inUsZjbzB3dQTosiLYqXkeOyGrbaM=";
```
