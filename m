From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Sat, 08 May 2021 07:26:13 +0000
Message-ID: <121655.rc628715264@nixpkgs.nixlore.dev>
In-Reply-To: <121655.rc626826669@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.rc626826669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r628715264
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ofxparse/default.nix b/pkgs/development/python-modules/ofxparse/default.nix
> @@ -1,18 +1,22 @@
> [...]
>  , beautifulsoup4
>  , lxml
>  }:
>  
>  buildPythonPackage rec {
>    pname = "ofxparse";
> -  version = "0.20";
> +  version = "0.20-3236cf";

I went back to my original change: modify ofxparse globally.
