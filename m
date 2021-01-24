From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sun, 24 Jan 2021 03:30:57 +0000
Message-ID: <110620.rc563231339@nixpkgs.nixlore.dev>
In-Reply-To: <110620@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563231339
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -1,6 +1,6 @@
>  # This file originates from node2nix
>  
> -{stdenv, nodejs, python2, util-linux, libtool, runCommand, writeTextFile}:
> +{stdenv, nodejs, python2, utillinux, libtool, runCommand, writeTextFile}:

utillinux is the alias, please revert
