From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erlang package set improvements
Date: Wed, 25 Aug 2021 01:06:29 +0000
Message-ID: <135450.c905089514@nixpkgs.nixlore.dev>
In-Reply-To: <135450@nixpkgs.nixlore.dev>
References: <135450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135450#issuecomment-905089514
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to merge.
I just have a question that can be answered after merging.
Regarding your first point. Were you trying to override erlang24 ? I am curious about the use case since I can't figure out the reason.
I'm not sure I understand that second part
```
Similarly, the package set beam.packages.erlangR24 was completely separate from beam.packages.erlang, sharing no evaluations.
```
` erlang = packagesWith interpreters.erlang;`
if `erlang = erlangR24;` would that not evaluate to the same thing ? I'm sure you are right, but I am curious to understand.
