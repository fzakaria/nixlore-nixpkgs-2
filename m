From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: fix when executable is not a bool
Date: Tue, 30 May 2023 12:44:01 +0000
Message-ID: <234862.c1568369983@nixpkgs.nixlore.dev>
In-Reply-To: <234862@nixpkgs.nixlore.dev>
References: <234862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234862#issuecomment-1568369983
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now fixed in h-m https://github.com/nix-community/home-manager/pull/4036.

Could we revert this workaround PR? Allowing anything can `toString` as `executable` makes no sense and is error-prone.
