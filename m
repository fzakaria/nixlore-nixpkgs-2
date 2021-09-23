From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: change timer wantedBy to timers.target & add snapshotOnBoot
Date: Thu, 23 Sep 2021 02:49:07 +0000
Message-ID: <136925.rc714437255@nixpkgs.nixlore.dev>
In-Reply-To: <136925.rc713759425@nixpkgs.nixlore.dev>
References: <136925@nixpkgs.nixlore.dev> <136925.rc713759425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136925#discussion_r714437255
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -9,6 +9,14 @@ in
>  {
>    options.services.snapper = {
>  
> +    snapshotOnBoot = mkOption {

changed the option to snapshotRootOnBoot, if someone wants to implement snapshotting all profiles on boot then they may do it in a separate pr
