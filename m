From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.heystone: fix darwin dylibs
Date: Sun, 05 Feb 2023 05:31:17 +0000
Message-ID: <214680.c1416927254@nixpkgs.nixlore.dev>
In-Reply-To: <214680@nixpkgs.nixlore.dev>
References: <214680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214680#issuecomment-1416927254
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build haskellPackages.heystone
@ofborg build haskellPackages.bytepatch

Trying again after adding `fixDarwinDylibNames` to the actual `keystone` package just to see if it makes a difference.

_edit_: I'm not sure what is going on, but it seems like that didn't work either: https://github.com/NixOS/nixpkgs/pull/214680/checks?check_run_id=11115747683.
