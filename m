From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at unstable-2022-09-30
Date: Wed, 15 Feb 2023 20:40:36 +0000
Message-ID: <194099.rc1107699934@nixpkgs.nixlore.dev>
In-Reply-To: <194099.rc1107672889@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev> <194099.rc1107672889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099#discussion_r1107699934
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tigerbeetle/default.nix b/pkgs/servers/tigerbeetle/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, zig
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "tigerbeetle";
> +  version = "unstable-2022-09-30";

I thought since these versions are pre-release it makes more sense to use `unstable`. However, I think now IIRC `unstable-DDDD-MM-YY` is only for packages without git tags.
