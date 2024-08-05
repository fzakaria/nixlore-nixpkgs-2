From: "david-r-cox" <david-r-cox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pytorch on darwin with GPU (MPS) support
Date: Mon, 05 Aug 2024 05:46:31 +0000
Message-ID: <243868.c2268220186@nixpkgs.nixlore.dev>
In-Reply-To: <243868@nixpkgs.nixlore.dev>
References: <243868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243868#issuecomment-2268220186
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People looking for a work-around might find [this flake](https://github.com/david-r-cox/pytorch-darwin-env) helpful. It's based on @n8henrie's wheel approach.

```bash
nix run "github:david-r-cox/pytorch-darwin-env#verificationScript"
```
