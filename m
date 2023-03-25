From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Sat, 25 Mar 2023 13:20:39 +0000
Message-ID: <219493.c1483822103@nixpkgs.nixlore.dev>
In-Reply-To: <219493@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#issuecomment-1483822103
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Succeeds all tests on both aarch64-linux and x86_64-linux and should be good to go in.

for x86_64-linux:

```
/nix/store/481g0na8bka1apr9n5bld1ymjyfysi0r-vm-test-run-basic-multi-node-ceph-cluster
/nix/store/33y9ca4ck0w4biqsjzndj1f6mnqq3l00-vm-test-run-basic-single-node-ceph-cluster
/nix/store/inppp8zcm5ca4k4jhyh284z18a5hfkjz-vm-test-run-basic-single-node-ceph-cluster-bluestore
```
