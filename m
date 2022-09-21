From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 5.2.0 -> 5.3.1
Date: Wed, 21 Sep 2022 11:04:09 +0000
Message-ID: <192089.c1253544473@nixpkgs.nixlore.dev>
In-Reply-To: <192089@nixpkgs.nixlore.dev>
References: <192089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192089#issuecomment-1253544473
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also such logs 
```
do not know how to unpack source archive /nix/store/i8w26qrbdv16w5amyfk369xrrnw3xnj1-source
/nix/store/ffjdm44bpg5h9ydfapsviygp8gylvfh8-stdenv-linux/setup: line 101: /dev/null: No such file or directory
/nix/store/ffjdm44bpg5h9ydfapsviygp8gylvfh8-stdenv-linux/setup: line 82: /dev/null: No such file or directory
/nix/store/ffjdm44bpg5h9ydfapsviygp8gylvfh8-stdenv-linux/setup: line 84: /dev/null: No such file or directory
error: builder for '/nix/store/8iwn5c0jrnk99x5jiasgkw834jix1wgd-tensorflow-2.10.0-rc0-deps.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > cp: setting permissions for 'source/tensorflow/python/util': Operation not supported
       > cp: setting permissions for 'source/tensorflow/security': Operation not supported
       > cp: setting permissions for 'source/tensorflow/stream_executor': Operation not supported
       > cp: setting permissions for 'source/tensorflow/tools': Operation not supported
       > cp: setting permissions for 'source/third_party': Operation not supported
       > cp: setting permissions for 'source/tools': Operation not supported
       > do not know how to unpack source archive /nix/store/i8w26qrbdv16w5amyfk369xrrnw3xnj1-source
       > /nix/store/ffjdm44bpg5h9ydfapsviygp8gylvfh8-stdenv-linux/setup: line 101: /dev/null: No such file or directory
       > /nix/store/ffjdm44bpg5h9ydfapsviygp8gylvfh8-stdenv-linux/setup: line 82: /dev/null: No such file or directory
       > /nix/store/ffjdm44bpg5h9ydfapsviygp8gylvfh8-stdenv-linux/setup: line 84: /dev/null: No such file or directory
       For full logs, run 'nix log /nix/store/8iwn5c0jrnk99x5jiasgkw834jix1wgd-tensorflow-2.10.0-rc0-deps.tar.gz.drv'.
```
