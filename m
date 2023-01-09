From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_assimp:_5.1.3_=E2=86=92_5.2.5?=
Date: Mon, 09 Jan 2023 02:18:03 +0000
Message-ID: <209740.c1375029131@nixpkgs.nixlore.dev>
In-Reply-To: <209740@nixpkgs.nixlore.dev>
References: <209740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209740#issuecomment-1375029131
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 209740` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages built:
> 
> While this builds, the `assimp` binary is no longer there. The `lib` output is fine, but the `out` output is empty. Is that expected / also the case on Linux?

Unsure, it was a version bump due to https://github.com/NixOS/nixpkgs/pull/206907 and only checked compilation.

Removed the flag changes, could you check if this still has the issue you noticed?
