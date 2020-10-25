From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: use shared libslirp instead of vendored
Date: Sun, 25 Oct 2020 00:06:37 +0000
Message-ID: <101608.c716071489@nixpkgs.nixlore.dev>
In-Reply-To: <101608@nixpkgs.nixlore.dev>
References: <101608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101608#issuecomment-716071489
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `use shared libslirp instead of vendored` is accurate and sufficient as a commit message.

But it doesn't contain the *why* we did it. Stating what has been done can ofte be extracted from the changes but not the reason for that change.

Let me propose the following:

```
qemu: use shared libslirp


In the past we had to patch the bundled libslurp multiple times (e.g. #76065 &
#79050) while we have & had a proper package for libslurp. With this change we
can apply patches for libslurp once in a straight forward fashion and those
will also apply to QEMU.
```
