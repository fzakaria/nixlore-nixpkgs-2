From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: retain libSDL2main.a
Date: Sun, 01 May 2022 16:44:41 +0000
Message-ID: <149601.c1114281198@nixpkgs.nixlore.dev>
In-Reply-To: <149601@nixpkgs.nixlore.dev>
References: <149601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149601#issuecomment-1114281198
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some packages explicitly need `libSDL2main.a` which currently gets eliminated.

I'm not sure that's the full story — it seems like it's getting moved to the dev output, not eliminated.  So the question is, why don't dependent packages find it from the dev output?
