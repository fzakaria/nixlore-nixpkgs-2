From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: Move staging patches to prePatch
Date: Fri, 22 Oct 2021 19:43:16 +0000
Message-ID: <139641.rc734802323@nixpkgs.nixlore.dev>
In-Reply-To: <139641.rc724658924@nixpkgs.nixlore.dev>
References: <139641@nixpkgs.nixlore.dev> <139641.rc724658924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139641#discussion_r734802323
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/staging.nix b/pkgs/misc/emulators/wine/staging.nix
> @@ -12,7 +12,7 @@ in assert lib.getVersion wineUnstable == patch.version;
>  
>    name = "${self.name}-staging";
>  
> -  postPatch = self.postPatch or "" + ''
> +  prePatch = self.postPatch or "" + ''

Yeah, that makes more sense like this.
