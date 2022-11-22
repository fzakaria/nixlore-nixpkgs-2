From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: don't force SSE 4.2 on x86
Date: Tue, 22 Nov 2022 02:22:02 +0000
Message-ID: <202252.c1322928506@nixpkgs.nixlore.dev>
In-Reply-To: <202252@nixpkgs.nixlore.dev>
References: <202252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202252#issuecomment-1322928506
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about making this configurable instead assuming there is a real performance benefit from forcing SSE 4.2 on supported systems.
