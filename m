From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netperf: 20180613 -> 20210121
Date: Fri, 13 May 2022 16:54:35 +0000
Message-ID: <172775.rc872600592@nixpkgs.nixlore.dev>
In-Reply-To: <172775.rc872520652@nixpkgs.nixlore.dev>
References: <172775@nixpkgs.nixlore.dev> <172775.rc872520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172775#discussion_r872600592
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netperf/default.nix b/pkgs/applications/networking/netperf/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation {
>    meta = {
>      description = "Benchmark to measure the performance of many different types of networking";
>      homepage = "http://www.netperf.org/netperf/";
> -    license = "Hewlett-Packard BSD-like license";
> +    license = "MIT";

Thanks! Amended.
