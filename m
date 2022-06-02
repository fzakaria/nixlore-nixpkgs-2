From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Thu, 02 Jun 2022 20:23:56 +0000
Message-ID: <175998.c1145306651@nixpkgs.nixlore.dev>
In-Reply-To: <175998@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#issuecomment-1145306651
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So yeah, this all seems correct, but the wrapGAppsHook produces a binary for x86-64... :disappointed:. See https://github.com/NixOS/nixpkgs/issues/175045. Guess we can still merge this anyway, but another fix is needed to actually make it fully work.
