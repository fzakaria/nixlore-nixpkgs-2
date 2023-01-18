From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Wed, 18 Jan 2023 08:34:54 +0000
Message-ID: <204924.rc1073231782@nixpkgs.nixlore.dev>
In-Reply-To: <204924.rc1070492222@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev> <204924.rc1070492222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#discussion_r1073231782
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9312,6 +9312,10 @@ with pkgs;
>  
>    lv = callPackage ../tools/text/lv { };
>  
> +  lv_img_conv = callPackage ../development/tools/lv_img_conv  {
> +    inherit (darwin.apple_sdk.frameworks) CoreText;

Alright then I'll leave it as-is.
