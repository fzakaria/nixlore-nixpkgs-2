From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deno no longer working on darwin due to tinycc being broken
Date: Thu, 01 Sep 2022 06:54:37 +0000
Message-ID: <181982.c1233826537@nixpkgs.nixlore.dev>
In-Reply-To: <181982@nixpkgs.nixlore.dev>
References: <181982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181982#issuecomment-1233826537
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran it on my aarch64-darwin machine:
```shell
2 packages marked as broken and skipped:
nrpl tinycc

1 package built:
deno
[nix-shell:~/.cache/nixpkgs-review/pr-182311]$ deno
Deno 1.25.0
exit using ctrl+d or close()
> 2 + 2
4
```
