From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release-notes: add autoPatchelfHookWithLibgcc, explain libgcc changes
Date: Thu, 08 Jun 2023 21:42:58 +0000
Message-ID: <232000.c1583421723@nixpkgs.nixlore.dev>
In-Reply-To: <232000@nixpkgs.nixlore.dev>
References: <232000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232000#issuecomment-1583421723
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because `stdenv.cc` might not have a `libgcc` output.

Shouldn't compilation of things that depend on `libgcc` fail in those cases? (or is `libgcc` included by other means?)
