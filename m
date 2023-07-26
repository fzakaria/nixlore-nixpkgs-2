From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 26 Jul 2023 09:40:33 +0000
Message-ID: <177272.rc1274679342@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1270741530@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1270741530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1274679342
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -179,7 +266,7 @@ let
>        Known issues:
>      '' + (lib.concatStrings (map (issue: " - ${issue}\n") attrs.meta.knownVulnerabilities)) + ''
>  
> -        You can install it anyway by allowing this package, using the
> +        You can install it anyways by allowing this package, using the

"anyway" is the more conventional phrasing.
