From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuaPackage: throw instead of marking as broken package
Date: Sun, 26 Mar 2023 14:58:23 +0000
Message-ID: <219846.c1484122067@nixpkgs.nixlore.dev>
In-Reply-To: <219846@nixpkgs.nixlore.dev>
References: <219846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219846#issuecomment-1484122067
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some bug.  We had `luajitPackages.cqueues.meta.broken -> false` and now it's
```
error: cqueues not supported for interpreter lua
```
