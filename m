From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs say lustrate "won't touch", but it duplicates
Date: Mon, 04 Oct 2021 05:43:39 +0000
Message-ID: <140385.c933160498@nixpkgs.nixlore.dev>
In-Reply-To: <140385@nixpkgs.nixlore.dev>
References: <140385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140385#issuecomment-933160498
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching the cp to mv would still touch the directory so the docs should be updated to "...will move the item to a temporary location and back..."
