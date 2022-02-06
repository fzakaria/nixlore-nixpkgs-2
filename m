From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptopp: add an option to build with OpenMP
Date: Sun, 06 Feb 2022 16:14:06 +0000
Message-ID: <158367.c1030864181@nixpkgs.nixlore.dev>
In-Reply-To: <158367@nixpkgs.nixlore.dev>
References: <158367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158367#issuecomment-1030864181
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building on Linux with GCC and CLang, with and without OpenMP.

---

Quick nipkgs-review with default build:

```session
1 package marked as broken and skipped:
amuleDaemon

6 packages built:
amule amuleGui cryptopp megacmd megasync rockbox_utility
```
