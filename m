From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: fix missing library for PlistBuddy
Date: Tue, 30 Mar 2021 11:15:42 +0000
Message-ID: <117967.c810137086@nixpkgs.nixlore.dev>
In-Reply-To: <117967@nixpkgs.nixlore.dev>
References: <117967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117967#issuecomment-810137086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just changed the base branch of this PR to `staging`. I hope this was the right course of action here.

Seemed to work.

---

🤔 this is not new, right?

```
find: File system loop detected; ‘../results/xcbuild/usr’ is part of the same file system loop as ‘../results/xcbuild’.
find: File system loop detected; ‘../results/xcbuild/Platforms/MacOSX.platform/usr’ is part of the same file system loop as ‘../results/xcbuild/Platforms/MacOSX.platform’.
find: File system loop detected; ‘../results/xcbuild/Toolchains/XcodeDefault.xctoolchain/usr’ is part of the same file system loop as ‘../results/xcbuild/Toolchains/XcodeDefault.xctoolchain’.
```
