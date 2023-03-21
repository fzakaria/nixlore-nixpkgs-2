From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the best way to install from staging-next?
Date: Tue, 21 Mar 2023 22:34:03 +0000
Message-ID: <222416.c1478682910@nixpkgs.nixlore.dev>
In-Reply-To: <222416@nixpkgs.nixlore.dev>
References: <222416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222416#issuecomment-1478682910
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Flakes you can simply use the url `github:nixos/nixpkgs/staging-next`.
So, for example, to use it with `nix shell`:
```console
nix shell github:nixos/nixpkgs/staging-next#package-name
```
