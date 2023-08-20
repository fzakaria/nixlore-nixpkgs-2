From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Woodpecker improvements
Date: Sun, 20 Aug 2023 20:22:33 +0000
Message-ID: <249964.c1685389813@nixpkgs.nixlore.dev>
In-Reply-To: <249964@nixpkgs.nixlore.dev>
References: <249964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249964#issuecomment-1685389813
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And we can't really test the server AFAIK, as it needs to be provided a token from Gitea in order to register itself. This can't be provided at evaluation time in the tests, as it needs a pre-existing instance running.

IIRC this can all be build with api calls but yes it would be a lot of work.

> Unfortunately, testing the agent itself makes little sense.

Can you elaborate on this?
