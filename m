From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathToolkit: 2.6.6 -> 2.6.7
Date: Sun, 23 May 2021 00:00:34 +0000
Message-ID: <121491.rc637464815@nixpkgs.nixlore.dev>
In-Reply-To: <121491.patch.9da90bfa87ef@nixpkgs.nixlore.dev>
References: <121491@nixpkgs.nixlore.dev> <121491.patch.9da90bfa87ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121491#discussion_r637464815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oath-toolkit/update.sh b/pkgs/tools/security/oath-toolkit/update.sh
> @@ -0,0 +1,49 @@
> +#!/bin/sh

Please use nix-shell so that @r-ryantm can run the script.
