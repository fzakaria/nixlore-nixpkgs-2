From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 13:20:12 +0000
Message-ID: <257452.c1742079796@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742079796
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, thanks. The issue I'm having locally with these changes is that I can't get `duckdb` to skip the `test_remote_optimizer` test. :(

this one?
"Test using a remote optimizer pass in case thats important to someone"
can't just add that string in the exclude list? i don't see any .test files with that name or functions in the python dir.
