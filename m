From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.invisible-watermark: init at 0.1.5
Date: Mon, 07 Nov 2022 12:00:15 +0000
Message-ID: <194961.c1305500835@nixpkgs.nixlore.dev>
In-Reply-To: <194961@nixpkgs.nixlore.dev>
References: <194961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194961#issuecomment-1305500835
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you had some time to investigate yet?

Can you open an issue? There are a few issues with `pythonRelaxDepsHook` that I need to investigate, but I don't have time right now.

If this is a blocker for this PR, just use the classic `substituteInPlace` approach for now.
