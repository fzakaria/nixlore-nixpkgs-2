From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: remove references to build dependencies
Date: Wed, 28 Feb 2024 07:17:09 +0000
Message-ID: <253156.c1968370771@nixpkgs.nixlore.dev>
In-Reply-To: <253156@nixpkgs.nixlore.dev>
References: <253156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253156#issuecomment-1968370771
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam @SuperSandro2000 doesn’t `nuke-refs` also remove dynamic loader reference? 😬

```
$ file /nix/store/ip600n5nk8k1j8kkjwbh35qqg4frkwri-nodejs-20.11.1/bin/node
/nix/store/ip600n5nk8k1j8kkjwbh35qqg4frkwri-nodejs-20.11.1/bin/node: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.38-44/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```
