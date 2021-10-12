From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 12 Oct 2021 19:02:30 +0000
Message-ID: <141189.c941303969@nixpkgs.nixlore.dev>
In-Reply-To: <141189@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#issuecomment-941303969
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
client #   File "/run/current-system/sw/bin/do_test", line 51
client #     await matrix.close()
client #     ^
client # SyntaxError: 'await' outside async function
```

How do I fix this? I guess that I can't simply make the callback itself async, so maybe using `asyncio.run` again? (Note that this isn't important, the test still runs fine wihtout that line alltogether.)
