From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stdenv:_let_aarch64_use_gcc_=E2=89=A510?=
Date: Fri, 22 Jul 2022 20:24:47 +0000
Message-ID: <108305.c1192909893@nixpkgs.nixlore.dev>
In-Reply-To: <108305@nixpkgs.nixlore.dev>
References: <108305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108305#issuecomment-1192909893
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any progress on this issue? I maintain a package that has ICE with gcc 9 and has #108111 with gcc 10 on aarch64, so it was marked as broken on aarch64 in #173671 (and I have completely no idea how to un-break it as it seems all nixpkgs compilers just fail on it due to those issues).
