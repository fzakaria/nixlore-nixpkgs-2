From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix #91570 cassandra driver
Date: Sat, 27 Jun 2020 10:50:06 +0000
Message-ID: <91662.c650541979@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662#issuecomment-650541979
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @turion likely you're pulling from pypi, and upstream removes the tests before uploading the sdist.

@jonringer How could the tests ever work before then? `cassandra-driver` used `fetchPypi` since 2 years already, and it used to work a few months before.
