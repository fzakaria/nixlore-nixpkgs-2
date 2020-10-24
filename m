From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 6.10.2 -> 6.12.7
Date: Sat, 24 Oct 2020 15:38:30 +0000
Message-ID: <101559.c715942495@nixpkgs.nixlore.dev>
In-Reply-To: <101559@nixpkgs.nixlore.dev>
References: <101559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101559#issuecomment-715942495
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures reported by `nixpkgs-review` above are all due to `ceph` failing to build. This is not due to this PR since `ceph` is already [failing on master](https://hydra.nixos.org/job/nixpkgs/trunk/ceph.x86_64-linux).
