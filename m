From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and aws-sam-cli's botocore
Date: Wed, 13 Jan 2021 06:33:27 +0000
Message-ID: <108516.c759238205@nixpkgs.nixlore.dev>
In-Reply-To: <108516@nixpkgs.nixlore.dev>
References: <108516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108516#issuecomment-759238205
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there is only a single $PYTHONPATH and ordering matters.

https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-151461850

```console
$ nix-shell -p aws-sam-cli awscli2 --run 'echo $PYTHONPATH'
```
