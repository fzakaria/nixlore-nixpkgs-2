From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: add environment config
Date: Sun, 28 May 2023 20:15:26 +0000
Message-ID: <234652.c1566249924@nixpkgs.nixlore.dev>
In-Reply-To: <234652@nixpkgs.nixlore.dev>
References: <234652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234652#issuecomment-1566249924
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are already some modules that also do this, so it's not without precedence.

I suppose it's okay, but if we do it it should be called "environment", as attrsets are always merged in NixOS modules, so the "extra" is meaningless.  (And I think it should default to `{}`).
