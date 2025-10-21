From: "clotodex" <clotodex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Torchrun does not have propagatedBuiltInputs in its PYTHONPATH
Date: Tue, 21 Oct 2025 20:16:43 +0000
Message-ID: <231349.c3429409224@nixpkgs.nixlore.dev>
In-Reply-To: <231349@nixpkgs.nixlore.dev>
References: <231349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231349#issuecomment-3429409224
X-GitHub-Login: clotodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also facing a version of this
```
Traceback (most recent call last):
  File "/nix/store/0xkyni1ik0pnqi3wlb3v666k3ap34qca-python3.13-torch-2.8.0/bin/.torchrun-wrapped", line 6, in <module>
    from torch.distributed.run import main
  File "/nix/store/0xkyni1ik0pnqi3wlb3v666k3ap34qca-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/__init__.py", line 35, in <module>
    from typing_extensions import ParamSpec as _ParamSpec
ModuleNotFoundError: No module named 'typing_extensions'
```
