From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.bitwarden-cli: add alias
Date: Tue, 25 Jul 2023 21:31:50 +0000
Message-ID: <245416.rc1274142497@nixpkgs.nixlore.dev>
In-Reply-To: <245416.rc1274108061@nixpkgs.nixlore.dev>
References: <245416@nixpkgs.nixlore.dev> <245416.rc1274108061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245416#discussion_r1274142497
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -84332,426 +84332,6 @@ in
>      bypassCache = true;
>      reconstructLock = true;
>    };
> -  "@bitwarden/cli" = nodeEnv.buildNodePackage {

It was already removed from `node-packages.json` in the previous PR at https://github.com/NixOS/nixpkgs/pull/218923/files#diff-9388697b10937594885d71791491e681da1807310617ed9ad03927f9776cb309L6
