From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:00:15 +0000
Message-ID: <171949.rc939702533@nixpkgs.nixlore.dev>
In-Reply-To: <171949.patch.1dfbd94b7787@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.patch.1dfbd94b7787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939702533
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/hbase.nix b/nixos/modules/services/databases/hbase.nix
> @@ -35,16 +35,12 @@ in {
>    ###### interface
>  
>    options = {
> +    services.hbase-standalone = {

the module file should be renamed as well, and we'll need a few `mkRenamedOptionModule` for these.
