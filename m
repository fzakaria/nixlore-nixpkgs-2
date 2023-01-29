From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: fix pname usage
Date: Sun, 29 Jan 2023 01:58:57 +0000
Message-ID: <213269.rc1089849035@nixpkgs.nixlore.dev>
In-Reply-To: <213269.rc1089848852@nixpkgs.nixlore.dev>
References: <213269@nixpkgs.nixlore.dev> <213269.rc1089848852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213269#discussion_r1089849035
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
> @@ -7,7 +7,7 @@
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> -  name = "cotp";

Aren't the hash only depending on the content of the resulting vendor directory?
