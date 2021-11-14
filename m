From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sun, 14 Nov 2021 04:30:36 +0000
Message-ID: <145795.c968204082@nixpkgs.nixlore.dev>
In-Reply-To: <145795@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#issuecomment-968204082
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000 Might be easier to split up this PR into three.

`etcd` and `etcd_3_4` version bumps could be merged immediately.

`etcd_3_5` looks like it's needs some changes to the build process.

`nixos/etcd` + tests + changing default version looks much more complicated with breaking changes that will need to be handled.
