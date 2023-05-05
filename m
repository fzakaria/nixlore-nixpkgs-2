From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owncloud-client: 2.11.0.8354 -> 3.2.1
Date: Fri, 05 May 2023 10:00:41 +0000
Message-ID: <226181.rc1185912211@nixpkgs.nixlore.dev>
In-Reply-To: <226181.rc1175363996@nixpkgs.nixlore.dev>
References: <226181@nixpkgs.nixlore.dev> <226181.rc1175363996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226181#discussion_r1185912211
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix b/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, fetchFromGitHub
> +, mkDerivation
> +, cmake
> +, qtbase
> +}:
> +
> +mkDerivation rec {

Fixed in https://github.com/NixOS/nixpkgs/pull/230081
