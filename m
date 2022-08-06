From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp needs a more recent cairo or green fringe will appear on text
Date: Sat, 06 Aug 2022 18:15:11 +0000
Message-ID: <185385.c1207258415@nixpkgs.nixlore.dev>
In-Reply-To: <185385@nixpkgs.nixlore.dev>
References: <185385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185385#issuecomment-1207258415
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above PR solved the issue, thanks a lot! For people wanting to test before it gets into unstable you can do:

```
nix run github:NixOS/nixpkgs?rev=6206494db6ca6bace6fe8968cc35783fee5ad450#gimp
```

but it takes a few hours to compile until Hydra compiles it.
