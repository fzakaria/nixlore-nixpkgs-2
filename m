From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: fix pname usage
Date: Sun, 29 Jan 2023 23:32:57 +0000
Message-ID: <213269.rc1090076482@nixpkgs.nixlore.dev>
In-Reply-To: <213269.rc1089848852@nixpkgs.nixlore.dev>
References: <213269@nixpkgs.nixlore.dev> <213269.rc1089848852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213269#discussion_r1090076482
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
> @@ -7,7 +7,7 @@
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> -  name = "cotp";

Fixed. Thank you!
