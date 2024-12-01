From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: static build of postgresql (and thus libpq) fails
Date: Sun, 01 Dec 2024 14:59:30 +0000
Message-ID: <191920.c2509804841@nixpkgs.nixlore.dev>
In-Reply-To: <191920@nixpkgs.nixlore.dev>
References: <191920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191920#issuecomment-2509804841
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/345289 has been merged, `pkgsStatic.postgresql` now builds on staging - and at least `libpq.a` is usable.
