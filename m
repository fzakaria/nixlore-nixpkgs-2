From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.12 -> 21.04
Date: Fri, 25 Jun 2021 00:22:42 +0000
Message-ID: <122569.c868091808@nixpkgs.nixlore.dev>
In-Reply-To: <122569@nixpkgs.nixlore.dev>
References: <122569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122569#issuecomment-868091808
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-122569]$ results/ejabberd/bin/iex
/nix/store/a94napnlmxxvlsvycqf0ynnd6w0igrbq-ejabberd-21.04/bin/elixir: line 126: exec: erl: not found
```

I'm getting this if I try to run `iex` or `mix` binaries... presumably those scripts should have their `ERL_EXEC="erl"` lines patched.
