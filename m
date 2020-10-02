From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable ANGLE
Date: Fri, 02 Oct 2020 13:26:48 +0000
Message-ID: <99343.rc498820105@nixpkgs.nixlore.dev>
In-Reply-To: <99343.patch.6ce640d22a76@nixpkgs.nixlore.dev>
References: <99343@nixpkgs.nixlore.dev> <99343.patch.6ce640d22a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99343#discussion_r498820105
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -13,7 +13,7 @@ mkChromiumDerivation (base: rec {
>  
>    installPhase = ''
>      mkdir -p "$libExecPath"
> -    cp -v "$buildPath/"*.pak "$buildPath/"*.bin "$libExecPath/"
> +    cp -v "$buildPath/"*.so "$buildPath/"*.pak "$buildPath/"*.bin "$libExecPath/"

Could you note in a comment which shared objects this installs (would make the review easier)?
