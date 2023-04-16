From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: remove libSystem hack
Date: Sun, 16 Apr 2023 16:58:37 +0000
Message-ID: <226497.rc1167976309@nixpkgs.nixlore.dev>
In-Reply-To: <226497.rc1167976113@nixpkgs.nixlore.dev>
References: <226497@nixpkgs.nixlore.dev> <226497.rc1167976113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226497#discussion_r1167976309
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,89 +0,0 @@
> -{ lib

These files are dangling in nixpkgs before this PR...
