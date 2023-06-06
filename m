From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.psycopg: disable timing sensitive test
Date: Tue, 06 Jun 2023 14:38:06 +0000
Message-ID: <236281.r1465374685@nixpkgs.nixlore.dev>
In-Reply-To: <236281@nixpkgs.nixlore.dev>
References: <236281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236281#pullrequestreview-1465374685
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/psycopg/psycopg/blob/master/tests/conftest.py#L27

Kindly report this upstream and let's make sure we can disable the timing based tests.
