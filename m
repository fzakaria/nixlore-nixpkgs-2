From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Fri, 03 Sep 2021 07:44:38 +0000
Message-ID: <136489.rc701672385@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.fba71fbdc86d@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.fba71fbdc86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r701672385
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/frosty/default.nix b/pkgs/development/nim-packages/frosty/default.nix
> @@ -0,0 +1,8 @@
> +{ fetchFromGitHub }:
> +
> +fetchFromGitHub {

When I contributed Nitter to nixpkgs, I was not aware of the existence of fetch from Nimble. I believe it would be cleaner to fetch everything from Nimble in this case to ease the upgrade process of Nitter. I can do another pull request after this one to propose this change.
