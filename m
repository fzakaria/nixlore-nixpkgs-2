From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.10.3 -> 1.13.12
Date: Mon, 20 Mar 2023 13:24:15 +0000
Message-ID: <222154.rc1142107766@nixpkgs.nixlore.dev>
In-Reply-To: <222154.rc1142079133@nixpkgs.nixlore.dev>
References: <222154@nixpkgs.nixlore.dev> <222154.rc1142079133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222154#discussion_r1142107766
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5649,7 +5649,7 @@ with pkgs;
>    string-machine = callPackage ../applications/audio/string-machine { };
>  
>    stripe-cli = callPackage ../tools/admin/stripe-cli {
> -    buildGoModule = buildGo118Module; # tests fail with 1.19
> +    buildGoModule = buildGo119Module;

`buildGoModule` points to `buildGo120Module` right now. I think it can be dropped until next problems arise yeah.
