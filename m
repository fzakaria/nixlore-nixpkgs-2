From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole-rs: Add alias `wormhole-rs`
Date: Tue, 31 May 2022 20:16:28 +0000
Message-ID: <175535.c1142600135@nixpkgs.nixlore.dev>
In-Reply-To: <175535@nixpkgs.nixlore.dev>
References: <175535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175535#issuecomment-1142600135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
65-        if (
66-            my_date is None
67-            or my_date > cutoffdate
68:            or "preserve, reason:" in line.lower()
69-        ):
70-            continue
```
