From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 18:10:10 +0000
Message-ID: <93560.c688461637@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688461637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twhitehead: `libbpf` is quite a small package.  You can test e.g. on parent of commit 2c145f4588.  [Here](https://github.com/libbpf/libbpf/blob/v0.1.0/scripts/check-reallocarray.sh#L17) is the compiler command on file in `$TMP` that gets failed with that "impure path" message.
