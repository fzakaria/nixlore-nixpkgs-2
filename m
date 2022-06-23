From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkservice: init at 0.3
Date: Thu, 23 Jun 2022 13:39:37 +0000
Message-ID: <178727.rc905035555@nixpkgs.nixlore.dev>
In-Reply-To: <178727.rc905016513@nixpkgs.nixlore.dev>
References: <178727@nixpkgs.nixlore.dev> <178727.rc905016513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178727#discussion_r905035555
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/chkservice/default.nix b/pkgs/tools/admin/chkservice/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, cmake, ninja, pkg-config, systemd, ncurses, lib }:

Technical answer: nixpkgs-format accepts it.
```
nixpkgs-fmt  pkgs/tools/admin/chkservice/default.nix
0 / 1 have been reformatted
```

I think the idea of nixpkgs-format is that you must be consistent in newlines. As it all fits on  one line, nixpkgs-fmt is happy.

nixpkgs-fmt does not check for very long lines. But this one is short enough that it still makes sense.
