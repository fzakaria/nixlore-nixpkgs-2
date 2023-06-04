From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.32.1 -> 1.34.0
Date: Sun, 04 Jun 2023 09:35:34 +0000
Message-ID: <230111.c1575489283@nixpkgs.nixlore.dev>
In-Reply-To: <230111@nixpkgs.nixlore.dev>
References: <230111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230111#issuecomment-1575489283
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @teto what about `inherit (playwright-driver) version;`?

well, they don't match on patch version: 
- https://pypi.org/project/playwright/#history 
- https://github.com/microsoft/playwright/releases
