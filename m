From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Pytorch
Date: Mon, 08 Jun 2020 23:46:52 +0000
Message-ID: <89403.c640945303@nixpkgs.nixlore.dev>
In-Reply-To: <89403@nixpkgs.nixlore.dev>
References: <89403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89403#issuecomment-640945303
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since https://github.com/NixOS/nixpkgs/pull/89802 was merged, and I'm able to build this on master:
```
[16:46:18] jon@nixos ~/projects/nixpkgs (master)
$ nix-build -A python3Packages.pytorch
/nix/store/nr2p2w6mrs8rqnj43ngzw3jq5gixsjai-python3.7-pytorch-1.5.0
```
I'm going to considered this issue resolved.
