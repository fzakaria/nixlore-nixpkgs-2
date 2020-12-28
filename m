From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ceph: test bluestore and ceph-volume
Date: Mon, 28 Dec 2020 18:30:20 +0000
Message-ID: <107822.r559256213@nixpkgs.nixlore.dev>
In-Reply-To: <107822@nixpkgs.nixlore.dev>
References: <107822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107822#pullrequestreview-559256213
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of the commit messages being `ceph:`, i would do `nixosTests.ceph:` as you're not affecting the underlying package, just the nixos tests.
