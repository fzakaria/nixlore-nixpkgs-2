From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Thu, 23 Feb 2023 16:26:57 +0000
Message-ID: <207135.c1442071609@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1442071609
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore, I do need a bit more detail to do the upload, just because it's very hard not to mess up. Here's an example of a good request: #183487

I've put the hashes in the description of changes. This should roughly translate to

```
$ sha256sum ./bootstrap-tools.tar.xz ./busybox
689bedb167ae4076dbd7804667612238ace3427e3a877c7776eb8f11ac06d1e1  ./bootstrap-tools.tar.xz
8ed00fc4b992c3a0a8537fc23d9cd983843c87ad440df6f3e72657255d5c3a6e  ./busybox
```

The targeted commit is `7244b4babe85d158883c3bf949abf7947a050f38`.

Let me know if you need more information.
