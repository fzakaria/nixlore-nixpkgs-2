From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Sat, 13 Nov 2021 17:26:52 +0000
Message-ID: <145752.c968104309@nixpkgs.nixlore.dev>
In-Reply-To: <145752@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#issuecomment-968104309
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should at least try and see if it works. I think upstream has a good amount of tests.

Which we don't actually run.

> I still think patching it to support newer versions of typed_ast should be safe(ish). At least it is worth a try.

There you go, the import checks are happy. I haven't done any further testing, as I'm currently on a mobile connection while riding a train.

@ofborg build python39.tests python3Packages.argh python3Packages.aiohttp python3Packages.freezegun
