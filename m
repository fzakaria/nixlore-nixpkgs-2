From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Package.panda3d: init at 1.10.10
Date: Sun, 31 Oct 2021 21:10:48 +0000
Message-ID: <143874.rc739876679@nixpkgs.nixlore.dev>
In-Reply-To: <143874.patch.5038caf78a1a@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev> <143874.patch.5038caf78a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874#discussion_r739876679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panda3d/binary-hashes.nix b/pkgs/development/python-modules/panda3d/binary-hashes.nix
> @@ -0,0 +1,19 @@
> +version : builtins.getAttr version {

Can we build from source? Why are we not using fetchPypi? This should get an update script.
