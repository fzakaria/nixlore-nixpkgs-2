From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-20.09] spice: 0.14.2 -> 0.15.0
Date: Sun, 27 Jun 2021 13:51:27 +0000
Message-ID: <127445.c869167170@nixpkgs.nixlore.dev>
In-Reply-To: <127445@nixpkgs.nixlore.dev>
References: <127445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127445#issuecomment-869167170
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ git am --reject ca5bbc5692e052159bce1a75f55dc60b36078749.patch
Applying: With OpenSSL 1.1: Disable client-initiated renegotiation.
Checking patch server/reds.cpp...
error: server/reds.cpp: does not exist in index
Patch failed at 0001 With OpenSSL 1.1: Disable client-initiated renegotiation.
hint: Use 'git am --show-current-patch=diff' to see the failed patch
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
❯ git am --reject 95a0cfac8a1c8eff50f05e65df945da3bb501fc9.patch
Applying: With OpenSSL 1.0.2 and earlier: disable client-side renegotiation.
Checking patch server/red-stream.cpp...
error: server/red-stream.cpp: does not exist in index
Patch failed at 0001 With OpenSSL 1.0.2 and earlier: disable client-side renegotiation.
hint: Use 'git am --show-current-patch=diff' to see the failed patch
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
```

The patches don't apply at all given that the files they want to patch don't exist in 0.14.2. I'm too tired to dig deeper, sorry.
