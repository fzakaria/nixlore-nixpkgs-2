From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: require big-parallel on large, slow builds
Date: Mon, 26 Apr 2021 17:05:25 +0000
Message-ID: <120679.c827002347@nixpkgs.nixlore.dev>
In-Reply-To: <120679@nixpkgs.nixlore.dev>
References: <120679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120679#issuecomment-827002347
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest results are in:

ceph built in 13m (prev: 4h6m)
clickhouse built in 21m (prev: 7h55m)
aws-sdk-cpp built in 10m (prev: 1h43m)
pytorch built in 12m (prev: 2h16m)
qemu/qemu_full/qemu_kvm built in 16m/15m/4m (prev: 2h58m/2h16m/26m)
