From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: add package option
Date: Mon, 12 Dec 2022 20:00:27 +0000
Message-ID: <205827.c1347216107@nixpkgs.nixlore.dev>
In-Reply-To: <205827@nixpkgs.nixlore.dev>
References: <205827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205827#issuecomment-1347216107
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see this is a duplicate of https://github.com/NixOS/nixpkgs/pull/202611

However, in my case it's useful. Unless I overwrite the package in my personal configuration, I cannot use the DNS integration which relies on the newer `put` semantic. 

I have tested that unless I use the new package, the DNS entries do not show up. I wrote about this briefly in this issue: https://github.com/coredns/coredns/pull/5799
