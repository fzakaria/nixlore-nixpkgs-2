From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Sun, 03 Dec 2023 09:39:28 +0000
Message-ID: <251950.c1837425068@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1837425068
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release note is unclear as to how the config needs to actually be adjusted; I get the following error:
```
error: The option `services.mastodon.streamingProcesses' is used but not defined.
(use '--show-trace' to show detailed location information)
```
when evaluating my mastodon host against 23.11. Is that maybe just because it should be (but isn't) defaulting to `null`?

EDIT: no, whoops, was looking at the docs for 23.05, and only there _can_ it even be `null`.
