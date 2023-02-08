From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Wed, 08 Feb 2023 00:45:08 +0000
Message-ID: <212165.c1421713355@nixpkgs.nixlore.dev>
In-Reply-To: <212165@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#issuecomment-1421713355
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing due to hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/lc8niax8sggk6q3fxzpi01sf7j5h2d27-source.drv':
         specified: sha256-m55FKwqlAQ2Ge7y4RMFO4W1onu0NYARWrOygChJMxng=
            got:    sha256-UPenQh6+FBryQiOoeijsXkCZjlMzYljkg2aUtSFJFL4=
```
