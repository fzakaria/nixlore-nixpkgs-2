From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundmodem: init at 0.20
Date: Wed, 06 Jan 2021 20:18:14 +0000
Message-ID: <108570.c755630233@nixpkgs.nixlore.dev>
In-Reply-To: <108570@nixpkgs.nixlore.dev>
References: <108570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108570#issuecomment-755630233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the input. I've changed the two occurrences.
> Do you mind explaining what the difference is, please? It builds with both so they must be basically the same, no?

pkgconfig is an alias for pkg-config and shadowed in buildPythonPackage. We try to get rid of it slowly that we can remove the alias in the future.
