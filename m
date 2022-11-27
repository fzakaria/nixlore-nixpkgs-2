From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Sun, 27 Nov 2022 09:40:44 +0000
Message-ID: <172736.c1328207295@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#issuecomment-1328207295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocked evaluation on Hydra.
```
{UNKNOWN}: aggregate job ‘tested’ failed with the error:
  nixos.tests.oci-containers.podman.x86_64-linux: error:
    Function called without required argument "runCommandNoCC"
      at /nix/store/dm45k2jb9f3h9g42ck2qbyw18hmh5x7l-source/pkgs/build-support/docker/default.nix:22,
        did you mean "runCommandCC"?
```

https://github.com/NixOS/nixpkgs/pull/203213
