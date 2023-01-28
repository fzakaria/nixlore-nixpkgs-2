From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking.nix: hotfix evaluation
Date: Sat, 28 Jan 2023 08:41:31 +0000
Message-ID: <213118.c1407341893@nixpkgs.nixlore.dev>
In-Reply-To: <213118@nixpkgs.nixlore.dev>
References: <213118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213118#issuecomment-1407341893
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, `nixos.tests.networking.scripted.rename` still won't evaluate, but if I look right that wouldn't be a channel blocker.
```
error: The option `nodes' is used but not defined.
```
