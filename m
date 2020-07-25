From: "sclevine" <sclevine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: unify TOML generation
Date: Sat, 25 Jul 2020 19:15:49 +0000
Message-ID: <89744.c663890828@nixpkgs.nixlore.dev>
In-Reply-To: <89744@nixpkgs.nixlore.dev>
References: <89744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89744#issuecomment-663890828
X-GitHub-Login: sclevine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is addressed in yj v5.0.0 (even though the previous behavior technically adheres to the spec).

```bash
 onyx:yj stephen$ echo '{"a": 1}'|./yj -jt
a = 1
 onyx:yj stephen$ echo '{"a": 1.0}'|./yj -jt
a = 1.0
```
