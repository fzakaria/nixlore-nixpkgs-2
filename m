From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Sat, 15 Apr 2023 18:02:25 +0000
Message-ID: <225846.c1509916393@nixpkgs.nixlore.dev>
In-Reply-To: <225846@nixpkgs.nixlore.dev>
References: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1509916393
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this also fix building `androidsdk_9_0`? Recently it fails with:

@orivej can you please open an issue with a bug report for this build failure (including a specific nixpkgs commit and exact `nix-build` or `nix build` command which failed)?

It's probably my fault.  Please assign the issue to me and I will fix it.

> but maybe we should have a generic fix for `autoPatchelfHook` instead.

I think so too:
- https://github.com/NixOS/nixpkgs/issues/225963

If @orivej's problem turns out to be due to this then that will be the second issue report, and I will start working on a general `autoPatchelfHook` fix.  I'd like to have two test cases in order to do that (already have one).
