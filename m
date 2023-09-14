From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: add option to disable interactive
Date: Thu, 14 Sep 2023 11:01:02 +0000
Message-ID: <254769.rc1325779424@nixpkgs.nixlore.dev>
In-Reply-To: <254769.rc1324291243@nixpkgs.nixlore.dev>
References: <254769@nixpkgs.nixlore.dev> <254769.rc1324291243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254769#discussion_r1325779424
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
> @@ -27,15 +28,16 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libmnl libnftnl libpcap
>      gmp jansson libedit

Oh yeah, thanks! I've had this patch around for almost two years now, and am just now getting around to upstreaming it, so that must have got messed up in a rebase at some point.
