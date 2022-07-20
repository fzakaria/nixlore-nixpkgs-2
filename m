From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: fix hashes
Date: Wed, 20 Jul 2022 02:07:17 +0000
Message-ID: <181665.c1189725370@nixpkgs.nixlore.dev>
In-Reply-To: <181665@nixpkgs.nixlore.dev>
References: <181665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181665#issuecomment-1189725370
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. In fact, they should be valid again _now_. The team was able to fix the problem yesterday afternoon.

I'm not seeing this, sadly. For example, `https://cache.agilebits.com/dist/1P/op2/pkg/v2.5.1/op_linux_arm64_v2.5.1.zip` returns a file with a SHA-256 of `91f5615f98eb4bb29124d6317a3a7a5330c3415cf0f789aaaffbe5f353ee713a` (`sha256-kfVhX5jrS7KRJNYxejp6UzDDQVzw94mqr/vl81PucTo=`), which is equal to neither the original hash *or* the new one in this PR.
