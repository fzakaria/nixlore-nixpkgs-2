From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: 0.14.0 -> 0.14.3
Date: Thu, 06 Apr 2023 16:10:21 +0000
Message-ID: <224425.rc1160001939@nixpkgs.nixlore.dev>
In-Reply-To: <224425.rc1155780040@nixpkgs.nixlore.dev>
References: <224425@nixpkgs.nixlore.dev> <224425.rc1155780040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224425#discussion_r1160001939
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
> @@ -15,13 +16,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "sherlock";
> -  version = "0.14.0";
> +  version = "0.14.3";

Sorry, I am really confused by the upstream diff (the way github represents). but the commit updating to contains https://github.com/sherlock-project/sherlock/commit/d7fce940473848072e8deda541f02f403daa1e87 which is the last edit to sherlock.py and it's updating to version `0.14.3`. so the behabiour is correct. Approved!
