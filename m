From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.5.1 -> 2.5.2
Date: Fri, 11 Nov 2022 10:12:40 +0000
Message-ID: <200184.c1311497583@nixpkgs.nixlore.dev>
In-Reply-To: <200184@nixpkgs.nixlore.dev>
References: <200184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200184#issuecomment-1311497583
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build argocd

There is hash mismatch in darwin, maybe we want to investigate why that happened and probably use [`proxyVendor`](https://nixos.org/manual/nixpkgs/unstable/#ssec-language-go)
