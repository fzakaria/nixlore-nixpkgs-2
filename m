From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spirv-llvm-translator: 8.0.1 -> 12.0.0
Date: Sat, 17 Jul 2021 15:33:03 +0000
Message-ID: <130127.c881915765@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127#issuecomment-881915765
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fails on macos 10.15:

```
builder for '/nix/store/qypy7p9w5jvgpjf9yg1rack9b4hmrfws-spirv-llvm-translator-12.0.0.drv' failed with exit code 1; last 10 log lines:
  --------------------------
  |diff --git a/test/transcoding/enqueue_kernel.ll b/test/transcoding/enqueue_kernel.ll
  |index 1f0b360..761043e 100644
  |--- a/test/transcoding/enqueue_kernel.ll
  |+++ b/test/transcoding/enqueue_kernel.ll
  --------------------------
  File to patch:
  Skip this patch? [y]
  Skipping patch.
  9 out of 9 hunks ignored
```
