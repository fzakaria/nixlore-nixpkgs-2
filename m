From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal_tables: 1.2.0 -> git-3ce22da
Date: Fri, 27 Jan 2023 10:37:48 +0000
Message-ID: <209072.rc1088811492@nixpkgs.nixlore.dev>
In-Reply-To: <209072.patch.70c759ae2bcf@nixpkgs.nixlore.dev>
References: <209072@nixpkgs.nixlore.dev> <209072.patch.70c759ae2bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209072#discussion_r1088811492
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/temporal_tables.nix b/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
> @@ -2,15 +2,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "temporal_tables";
> -  version = "1.2.0";
> +  version = "git-3ce22da";

The convention is to name it `unstable-YYYY-MM-DD`
