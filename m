From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tox-node: 0.1.1 -> 0.2.0
Date: Sun, 11 Dec 2022 17:54:20 +0000
Message-ID: <205417.rc1045273008@nixpkgs.nixlore.dev>
In-Reply-To: <205417.rc1045199882@nixpkgs.nixlore.dev>
References: <205417@nixpkgs.nixlore.dev> <205417.rc1045199882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205417#discussion_r1045273008
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tox-node/default.nix b/pkgs/tools/networking/tox-node/default.nix
> @@ -1,42 +1,30 @@
> [...]
> +  cargoSha256 = "sha256-L5IvYA32W8cTnuWjeljge5X+LZ912ugtcvEKXLqYZ+k=";
>  
> -  SODIUM_USE_PKG_CONFIG = "yes";
> -
> -  doCheck = false;
> -
> -  cargoSha256 = "sha256-yHsYjKJJNjepvcNszj4XQ0DbOY3AEJMZOnz0cAiwO1A=";
> +  passthru.updateScript = gitUpdater {

I haven't tried to use it yet, just noticed that it was specified for lapce this way. Changed to `nix-update-script`.
