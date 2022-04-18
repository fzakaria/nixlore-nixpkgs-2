From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.kexec: better test if we are in a new system
Date: Mon, 18 Apr 2022 14:26:33 +0000
Message-ID: <168945.c1101451519@nixpkgs.nixlore.dev>
In-Reply-To: <168945@nixpkgs.nixlore.dev>
References: <168945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168945#issuecomment-1101451519
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like kexec is broken on aarch64.
The kernel image name is different there:

```
node1 # Cannot open `/nix/store/x6bq94jn4zyr3axwhdvvfl6kkz1plqz1-kexec-tree/bzImage': No such file or directory
node1 # Nothing has been loaded!
node1: must succeed: ! test -e /run/foo
```
