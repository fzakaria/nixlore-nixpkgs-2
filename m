From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.*: disable postgresql tests on darwin
Date: Sat, 29 Oct 2022 13:53:56 +0000
Message-ID: <198305.c1295843384@nixpkgs.nixlore.dev>
In-Reply-To: <198305@nixpkgs.nixlore.dev>
References: <198305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198305#issuecomment-1295843384
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the [reason why postgresql disables tests](https://www.postgresql.org/message-id/4D8E1BC5-BBCF-4B19-8226-359201EA8305%40gmail.com) is a different one from why our tests are failing, so I would at least want a reasonable explanation why they are failing.

Since they are failing only on Hydra and not e.g. on ofborg, I think it doesn't make sense to disable the tests, rather we should investigate what is going on with the builders currently (we are having *some* kind of issues atm definitely).

cc @roberth
