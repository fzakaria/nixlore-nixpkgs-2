From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Thu, 15 Jul 2021 17:28:04 +0000
Message-ID: <130063.rc670671397@nixpkgs.nixlore.dev>
In-Reply-To: <130063.rc669109483@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev> <130063.rc669109483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#discussion_r670671397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -35,6 +35,25 @@ let
> [...]
>  
> +    hyperspace-cli = super."@hyperspace/cli".override {
> +      nativeBuildInputs = [
> +          pkgs.makeWrapper
> +          pkgs.libtool
> +          pkgs.autoconf
> +          pkgs.automake
> +      ];

Is there even a static analyzer for nix? Also I am pretty sure that we are doing enough things which need evaluation anyway.

> If everything in nixpkgs stopped using with in this way that you're proposing, wouldn't it be better on a technical level?

No because we would need to repeat a long of things everywhere and that is not the goal.
