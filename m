From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server,gns3-gui: 2.2.35.1 -> 2.2.42
Date: Wed, 16 Aug 2023 14:06:40 +0000
Message-ID: <220547.rc1295973921@nixpkgs.nixlore.dev>
In-Reply-To: <220547.rc1295767106@nixpkgs.nixlore.dev>
References: <220547@nixpkgs.nixlore.dev> <220547.rc1295767106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220547#discussion_r1295973921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/truststore/default.nix b/pkgs/development/python-modules/truststore/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, python3

Because using `python3` here will pin it to just `python310` right now, and make it not work on `python311`.
