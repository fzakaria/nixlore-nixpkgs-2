From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_amuleGui,amuleDaemon:_remove_appendToName_to_ha?= =?utf-8?q?ve_a_consistent_packag=E2=80=A6?=
Date: Mon, 21 Feb 2022 20:24:28 +0000
Message-ID: <161257.rc811410841@nixpkgs.nixlore.dev>
In-Reply-To: <161257.rc811399485@nixpkgs.nixlore.dev>
References: <161257@nixpkgs.nixlore.dev> <161257.rc811399485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161257#discussion_r811410841
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1530,15 +1530,15 @@ with pkgs;
>  
>    amule = callPackage ../tools/networking/p2p/amule { };
>  
> -  amuleDaemon = appendToName "daemon" (amule.override {
> +  amuleDaemon = amule.override {

like this?
