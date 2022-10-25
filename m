From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lf: fix panic error on systems where user is not in /etc/passwd
Date: Tue, 25 Oct 2022 14:32:58 +0000
Message-ID: <196614.c1290654007@nixpkgs.nixlore.dev>
In-Reply-To: <196614@nixpkgs.nixlore.dev>
References: <196614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196614#issuecomment-1290654007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin fails with:

```
2022/10/18 16:08:34 user: user: Current requires cgo or $USER set in environment
2022/10/18 16:08:34 $USER variable is empty or not set
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x40 pc=0x112ab63]
```
