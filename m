From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btcpayserver: 1.0.7.2 -> 1.1.1
Date: Tue, 04 May 2021 11:18:41 +0000
Message-ID: <121680.rc625698863@nixpkgs.nixlore.dev>
In-Reply-To: <121680.patch.e2dc2b859674@nixpkgs.nixlore.dev>
References: <121680@nixpkgs.nixlore.dev> <121680.patch.e2dc2b859674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121680#discussion_r625698863
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -15,13 +15,13 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "btcpayserver";
> -  version = "1.0.7.0";

The deleted hunk must be `version = "1.0.7.2";`, otherwise the patch doesn't apply to master.
