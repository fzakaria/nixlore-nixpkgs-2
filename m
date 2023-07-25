From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.bitwarden-cli: add alias
Date: Tue, 25 Jul 2023 20:51:20 +0000
Message-ID: <245416.rc1274108061@nixpkgs.nixlore.dev>
In-Reply-To: <245416.patch.5950306f92d8@nixpkgs.nixlore.dev>
References: <245416@nixpkgs.nixlore.dev> <245416.patch.5950306f92d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245416#discussion_r1274108061
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -84332,426 +84332,6 @@ in
>      bypassCache = true;
>      reconstructLock = true;
>    };
> -  "@bitwarden/cli" = nodeEnv.buildNodePackage {

wont this get regenerated next time ? or the updater ignores everything aliased ?
