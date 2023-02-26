From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sun, 26 Feb 2023 18:40:06 +0000
Message-ID: <207135.c1445431753@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1445431753
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've uploaded them:

```
❯ aws s3 ls --recursive s3://nixpkgs-tarballs/stdenv-linux/aarch64/7244b4babe85d158883c3bf949abf7947a050f38
2023-02-26 13:23:59   20461272 stdenv-linux/aarch64/7244b4babe85d158883c3bf949abf7947a050f38/bootstrap-tools.tar.xz
2023-02-26 13:23:59     257384 stdenv-linux/aarch64/7244b4babe85d158883c3bf949abf7947a050f38/busybox

❯ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv-linux/aarch64/7244b4babe85d158883c3bf949abf7947a050f38/ ./
download: s3://nixpkgs-tarballs/stdenv-linux/aarch64/7244b4babe85d158883c3bf949abf7947a050f38/busybox to ./busybox
download: s3://nixpkgs-tarballs/stdenv-linux/aarch64/7244b4babe85d158883c3bf949abf7947a050f38/bootstrap-tools.tar.xz to ./bootstrap-tools.tar.xz

❯ sha256sum bootstrap-tools.tar.xz busybox
689bedb167ae4076dbd7804667612238ace3427e3a877c7776eb8f11ac06d1e1  bootstrap-tools.tar.xz
8ed00fc4b992c3a0a8537fc23d9cd983843c87ad440df6f3e72657255d5c3a6e  busybox

```
