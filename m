From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: add patch to fix build against 6.0 kernel headers
Date: Wed, 19 Oct 2022 20:08:39 +0000
Message-ID: <196146.c1284516984@nixpkgs.nixlore.dev>
In-Reply-To: <196146@nixpkgs.nixlore.dev>
References: <196146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196146#issuecomment-1284516984
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it an upstream patch? If not should it be forwarded there as well?

Agreed. If it's an upstream patch then `fetchpatch` is much preferred (AFAIK; and the source should definitely be documented in Nixpkgs). If this patch is from you then it should be sent upstream as well (and ideally it would even get merged so that we can use `fetchpatch`).
