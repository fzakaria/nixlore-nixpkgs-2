From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use standard mktexlsr instead of mktexlsr.pl
Date: Mon, 07 Aug 2023 18:16:20 +0000
Message-ID: <247738.c1668370484@nixpkgs.nixlore.dev>
In-Reply-To: <247738@nixpkgs.nixlore.dev>
References: <247738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247738#issuecomment-1668370484
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently the license-test no longer passes as [5ecc48b](https://github.com/NixOS/nixpkgs/commit/5ecc48b8fffc2e38a1603c4f11f8dafb021eb714) removed the fake "core" container (and hence gpl2), which changes the licenses of the smaller schemes:

Ouch. I suppose we must add `gpl2` to `texlive.infra`, since it is in every scheme and it pulls `bin.core`.
