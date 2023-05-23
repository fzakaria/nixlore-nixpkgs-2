From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: use etcd_3_5, etcd_3_3: mark vulnerable to CVE-2023-32082
Date: Tue, 23 May 2023 21:22:06 +0000
Message-ID: <233678.c1560138933@nixpkgs.nixlore.dev>
In-Reply-To: <233678@nixpkgs.nixlore.dev>
References: <233678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233678#issuecomment-1560138933
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The etcd-cluster test is failing due to some cert issues (it was also failing with etcd_3_3).

It was working 10 days ago so this should be addressed. https://hydra.nixos.org/build/219766212

The kubernetes tests need to pass as well.
