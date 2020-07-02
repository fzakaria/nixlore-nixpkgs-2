From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 2.2.1 -> 3.0.1
Date: Thu, 02 Jul 2020 13:25:10 +0000
Message-ID: <91915.c653004064@nixpkgs.nixlore.dev>
In-Reply-To: <91915@nixpkgs.nixlore.dev>
References: <91915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91915#issuecomment-653004064
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `python37Packages.transformers`: getting the same issue when launched from command-line or via `transformers-cli`. Not sure what's causing this, seems like it's trying to use py38.numpy for some reason??
>
> Let me check.

The command seems to work fine?
```
> $(nix-build --no-out-link -A python3Packages.transformers)/bin/transformers-cli
Neither PyTorch nor TensorFlow >= 2.0 have been found.Models won't be available and only tokenizers, configurationand file/data utilities can be used.
usage: transformers-cli <command> [<args>]

positional arguments:
  {convert,download,env,run,serve,login,whoami,logout,s3,upload}
[...]
```
