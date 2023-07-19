From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 17:45:49 +0000
Message-ID: <244152.rc1268436494@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1267074406@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1267074406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1268436494
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-app/default.nix b/pkgs/build-support/make-darwin-app/default.nix
> @@ -0,0 +1,74 @@
> +{

Renamed to `mkDarwinAppFromBin`. I think that conveys better what's going on.

Decided against unpack as that seems like something exclusively for `unpackPhase`. Also considered `mkDarwinDerivation`, but that's too generic imo.

Also added a description of the function.
