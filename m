From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owncloud-client: 2.11.0.8354 -> 3.2.1
Date: Sun, 23 Apr 2023 20:31:17 +0000
Message-ID: <226181.rc1174639559@nixpkgs.nixlore.dev>
In-Reply-To: <226181.rc1174628301@nixpkgs.nixlore.dev>
References: <226181@nixpkgs.nixlore.dev> <226181.rc1174628301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226181#discussion_r1174639559
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix b/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
> @@ -0,0 +1,25 @@
> +{ lib, fetchurl, mkDerivation, cmake, qtbase }:
> +
> +mkDerivation rec {
> +  pname = "libre-graph-api-cpp-qt-client";
> +  version = "0.13.2";

I see. Since the package is only used internally for owncloud-client, I guess that's fine.
