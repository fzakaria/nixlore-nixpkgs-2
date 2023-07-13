From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Thu, 13 Jul 2023 07:50:56 +0000
Message-ID: <234311.c1633743646@nixpkgs.nixlore.dev>
In-Reply-To: <234311@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#issuecomment-1633743646
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It now definitely builds the rust base components when building `linux_latest` or `linux_testing` on x86_64, however, there is still a recursive reference in the outputs

FYI; at least with a `manualConfig`, it still doesn't build anything Rust-related.
