From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulp: fix build
Date: Sat, 30 May 2020 14:24:44 +0000
Message-ID: <89210.c636337999@nixpkgs.nixlore.dev>
In-Reply-To: <89210@nixpkgs.nixlore.dev>
References: <89210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89210#issuecomment-636337999
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it locally, they build now. I guess `pulp` needs the `pkgs.purescript` within `propagatedNativeBuildInputs`, because without:
```
[nix-shell:~/ws/nixpkgs]$ pulp test
* ERROR: `purs` executable not found.
```
