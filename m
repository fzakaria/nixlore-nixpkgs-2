From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.14.0 -> 0.16.2
Date: Mon, 25 Apr 2022 07:56:39 +0000
Message-ID: <170192.c1108208436@nixpkgs.nixlore.dev>
In-Reply-To: <170192@nixpkgs.nixlore.dev>
References: <170192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170192#issuecomment-1108208436
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash mismatch, will have to figure out what is non-hermetic this time:
```
error: hash mismatch in fixed-output derivation '/nix/store/3z2z3w6zp7wq3lyd9nddmjl97rgfaplk-bazel-watcher-0.16.2-deps.tar.gz.drv':
         specified: sha256-LW5LJMS94D28SXDQB5ZHZ8RDHe3y6g+AN/4irJF3mOc=
            got:    sha256-RX9jZIfqm98Dnv4CSgfyP31fjdlgHRsldml1+/jExPI=
```
