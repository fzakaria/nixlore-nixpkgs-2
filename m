From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: switch to hash/vendorHash
Date: Wed, 21 Sep 2022 22:39:55 +0000
Message-ID: <192193.rc977041606@nixpkgs.nixlore.dev>
In-Reply-To: <192193.rc976385730@nixpkgs.nixlore.dev>
References: <192193@nixpkgs.nixlore.dev> <192193.rc976385730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192193#discussion_r977041606
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -93,14 +93,14 @@ repo_root=$(git rev-parse --show-toplevel)
>  
>  generate_hash() {

Don't think we can, AFAIK the hash type is whatever `nix` defaults to. This script was pinned to the same branch for its NIX_PATH but had to drop that to get the `updateScript` to work.
