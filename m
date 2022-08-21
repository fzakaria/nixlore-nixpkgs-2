From: "pimiento" <pimiento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torchvision: `UserWarning: Failed to load image Python extension: .../image.so`
Date: Sun, 21 Aug 2022 08:22:55 +0000
Message-ID: <162286.c1221497152@nixpkgs.nixlore.dev>
In-Reply-To: <162286@nixpkgs.nixlore.dev>
References: <162286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162286#issuecomment-1221497152
X-GitHub-Login: pimiento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, any ideas how to fix?
I have the same problem:
```
>>> import torchvision
/home/octopus/workdir/lib/python3.10/site-packages/torchvision/io/image.py:13: UserWarning: Failed to load image Python extension: /home/octopus/workdir/lib/python3.10/site-packages/torchvision/image.so: undefined symbol: _ZN3c105ErrorC2ENS_14SourceLocationESs
  warn(f"Failed to load image Python extension: {e}")
```

```
 $ pip freeze|grep torch
torch==1.12.0
torchvision==0.13.0
```
