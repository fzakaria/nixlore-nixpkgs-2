From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 08:32:34 +0000
Message-ID: <110442.c765233718@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-765233718
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing the `pname` affects `nix-env` users.

nix-env users are already in a tough spot, even from something like many similar packages being available. For example:
```
nix-env -i python37
nix-env -u '*'
```
will get you python3.10 installed.
