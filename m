From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Tue, 03 Jan 2023 23:36:21 +0000
Message-ID: <194367.c1370331745@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1370331745
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still an issue? Can this issue be closed?

How can I help test this? I have a M1 Pro. Currently, HLS is failing to build because of :

```
❯ nix run nixpkgs#haskell-language-server -- --version
[1/0/25 built, 6/19/48 copied (78.3/353.3 MiB), 6.2/39.2 MiB DL] fetching hls-rename-plugin-1.0.1.0-doc from https:/
error: cycle detected in build of '/nix/store/mn4cj42d5b99i1iky0k6z0iq0m8jwrix-ormolu-0.5.0.1.drv' in the references of output 'bin' from output 'out'
```

EDIT: of https://github.com/NixOS/nixpkgs/issues/140774
