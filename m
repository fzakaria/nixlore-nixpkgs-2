From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pop-shell features missing
Date: Sun, 23 Jan 2022 19:48:45 +0000
Message-ID: <156033.c1019554442@nixpkgs.nixlore.dev>
In-Reply-To: <156033@nixpkgs.nixlore.dev>
References: <156033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156033#issuecomment-1019554442
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem: the compiled (g)js are not executible in filesystem. I do not know a solution yet.

Most beautiful solution, fix chmod in pop-shell (but how ...).
Or after compiling with an workaround in nix.
Other solutions are set path to gjs during patching.

Till fixing, you can run this features in your in, with calling it per gjs ...
