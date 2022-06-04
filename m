From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: remove unused dylib of human_name
Date: Sat, 04 Jun 2022 13:02:10 +0000
Message-ID: <176240.c1146605391@nixpkgs.nixlore.dev>
In-Reply-To: <176240@nixpkgs.nixlore.dev>
References: <176240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176240#issuecomment-1146605391
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried looking again if there was a better way to just disable the `dylib` build. It looks like it might still be a limitation: https://github.com/rust-lang/rust/issues/56443#issuecomment-443899761.

I'm not sure if anything's changed since then, but the issue's still open, so I'm assuming not :disappointed:
