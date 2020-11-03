From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Fix build with glibc 2.32
Date: Tue, 03 Nov 2020 07:26:40 +0000
Message-ID: <101551.c720950445@nixpkgs.nixlore.dev>
In-Reply-To: <101551@nixpkgs.nixlore.dev>
References: <101551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101551#issuecomment-720950445
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a merge-with-master:

```
❯ nix-build nixos/release.nix -A tests.ceph-multi-node -A tests.ceph-single-node --arg supportedSystems '["x86_64-linux"]'
/nix/store/d3s1ljq8v9ljf17pv0xbl1ka3kkaja57-vm-test-run-basic-single-node-ceph-cluster
/nix/store/pfq35r5axw07br6q5la737bd5608syis-vm-test-run-basic-multi-node-ceph-cluste
```

Thank you :smile:
