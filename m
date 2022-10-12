From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bingo: 0.6.0 -> 0.7.0
Date: Wed, 12 Oct 2022 15:47:42 +0000
Message-ID: <195641.rc993634378@nixpkgs.nixlore.dev>
In-Reply-To: <195641.patch.16085338c099@nixpkgs.nixlore.dev>
References: <195641@nixpkgs.nixlore.dev> <195641.patch.16085338c099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195641#discussion_r993634378
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bingo/default.nix b/pkgs/development/tools/bingo/default.nix
> @@ -28,12 +21,6 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" ];
>  
> -  passthru.tests.version = testers.testVersion {

Why did you remove the version test?
