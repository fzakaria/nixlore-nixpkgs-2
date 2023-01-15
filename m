From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: unbreak on darwin
Date: Sun, 15 Jan 2023 23:46:04 +0000
Message-ID: <210894.rc1070716034@nixpkgs.nixlore.dev>
In-Reply-To: <210894.patch.0c9f7eaae017@nixpkgs.nixlore.dev>
References: <210894@nixpkgs.nixlore.dev> <210894.patch.0c9f7eaae017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210894#discussion_r1070716034
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12418,7 +12418,9 @@ with pkgs;
>  
>    toxvpn = callPackage ../tools/networking/toxvpn { };
>  
> -  toybox = callPackage ../tools/misc/toybox { };
> +  toybox = darwin.apple_sdk_11_0.callPackage ../tools/misc/toybox {

Is this available on Linux as well?
