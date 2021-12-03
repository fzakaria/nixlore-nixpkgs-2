From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python.pkgs.pythonNamespacesHook: check parent directory exists before removing child
Date: Fri, 03 Dec 2021 00:28:28 +0000
Message-ID: <148038.c985111354@nixpkgs.nixlore.dev>
In-Reply-To: <148038@nixpkgs.nixlore.dev>
References: <148038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148038#issuecomment-985111354
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/k00f5m9355vl5ziw8gq6jl957cv9rxvd-python3.9-pastescript-3.2.1
[16:26:29] jon@nixos ~/projects/nixpkgs (fix-pth-removal)
$ ls ./result/lib/python3.9/site-packages/
paste/                       PasteScript-3.2.1.dist-info/
[16:26:29] jon@nixos ~/projects/nixpkgs (fix-pth-removal)
$ ls ./result/lib/python3.9/site-packages/
paste  PasteScript-3.2.1.dist-info
```
