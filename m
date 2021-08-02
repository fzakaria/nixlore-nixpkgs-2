From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traefik: 2.4.8 -> 2.4.13
Date: Mon, 02 Aug 2021 08:14:43 +0000
Message-ID: <131867.c890820639@nixpkgs.nixlore.dev>
In-Reply-To: <131867@nixpkgs.nixlore.dev>
References: <131867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131867#issuecomment-890820639
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. A tricky conundrum. Personally I'd probably do a first retry loop to get to the point where we know the service is up, but then perhaps another request that _definitely_ has to pass first time?

So just adding a `client.wait_until_succeeds` on the first curl, before keeping the current two subtests?
