From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-09-15
Date: Thu, 06 Oct 2022 14:52:53 +0000
Message-ID: <191333.c1270203164@nixpkgs.nixlore.dev>
In-Reply-To: <191333@nixpkgs.nixlore.dev>
References: <191333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191333#issuecomment-1270203164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to notify the maintainers of all the packages that are updated during these mass updates?

Sadly not. The python package set has over 5000 packages and GitHub allows us to do 15 review requests.

> If it's not possible for technical reasons to ping all maintainers, perhaps it would make sense to have a python-maintainer team on GH?

That's a good idea. But we'd need some tooling that aggregates maintainers in `python3Packages`, resolves their github username, and updates the team list regularly.
