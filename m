From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.5.1 -> 1.6.0
Date: Fri, 31 Jul 2020 09:47:42 +0000
Message-ID: <94156.c667036675@nixpkgs.nixlore.dev>
In-Reply-To: <94156@nixpkgs.nixlore.dev>
References: <94156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94156#issuecomment-667036675
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, builds here with CUDA and Python 3.7:

```
% nix-build -A python37Packages.pytorchWithCuda
[...]
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torch
/nix/store/pz7979y2w5qvy463ymplnsvqv01vf06c-python3.7-pytorch-1.6.0
```
