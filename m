From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: add support for plugins
Date: Fri, 29 Sep 2023 21:46:20 +0000
Message-ID: <256710.c1741522030@nixpkgs.nixlore.dev>
In-Reply-To: <256710@nixpkgs.nixlore.dev>
References: <256710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256710#issuecomment-1741522030
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like the same issue: https://github.com/quic-go/quic-go/issues/4021

In that case the issue is that quic-go was incompatible with go 1.21. I see that the default version of go was bumped to 1.21 3 days ago: https://github.com/NixOS/nixpkgs/pull/254878
