From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: build with nss by default for signature support
Date: Tue, 25 May 2021 09:02:07 +0000
Message-ID: <124294.c847690093@nixpkgs.nixlore.dev>
In-Reply-To: <124294@nixpkgs.nixlore.dev>
References: <124294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124294#issuecomment-847690093
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the closure size increase is negligible so we might not even need to make it configurable.

That's also fine for me, when I did the comparison I was not sure whether it was correct.

Compromise: Utilise the existing "minimal" flag for switching off nss.
