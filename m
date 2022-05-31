From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixui: remove
Date: Tue, 31 May 2022 20:45:14 +0000
Message-ID: <174200.rc886115880@nixpkgs.nixlore.dev>
In-Reply-To: <174200.rc886103809@nixpkgs.nixlore.dev>
References: <174200@nixpkgs.nixlore.dev> <174200.rc886103809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174200#discussion_r886115880
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15893,11 +15893,6 @@ with pkgs;
>      sdk = true;
>    };
>  
> -  # only kept for nixui, see https://github.com/matejc/nixui/issues/27
> -  nwjs_0_12 = callPackage ../development/tools/node-webkit/nw12.nix {

Indeed, this was not removed. Fixed it.
