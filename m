From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 113: qemu-6.2.0: 1 advisory [8.8]
Date: Sun, 31 Jul 2022 12:12:19 +0000
Message-ID: <168683.c1200412682@nixpkgs.nixlore.dev>
In-Reply-To: <168683@nixpkgs.nixlore.dev>
References: <168683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168683#issuecomment-1200412682
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redhat closed their issue (https://access.redhat.com/security/cve/cve-2022-1050) because their packages are not built with PVRDMA support.

In order to built qemu with PVRDMA support (according to https://github.com/qemu/qemu/blob/master/docs/pvrdma.txt) one needs to configure with `--enable-rdma`.

AFAICS, we do not pass `--enable-rdma` and the rdma library is not an input to qemu. 

Should we close this issue as well?
