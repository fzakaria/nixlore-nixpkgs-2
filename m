From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Wed, 05 May 2021 19:06:25 +0000
Message-ID: <121655.rc626826669@nixpkgs.nixlore.dev>
In-Reply-To: <121655.patch.47ee5ed23f0c@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.patch.47ee5ed23f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r626826669
X-GitHub-Login: nlewo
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

I think we could instead define (or override) the required ofxparse in the ledger-autosync expression in order to expose a released version.
