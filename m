From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: fix regression if no setuptools is used
Date: Mon, 17 Oct 2022 15:42:52 +0000
Message-ID: <195055.c1281078920@nixpkgs.nixlore.dev>
In-Reply-To: <195055@nixpkgs.nixlore.dev>
References: <195055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195055#issuecomment-1281078920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope to change that for 22.11 to either `pyproject`, or removing the default entirely. Making this change will break those expressions anyway.

I am strongly for having no default to avoid those implicit defaults once and for all.

> Does `pyproject` also works with projects that have a `setup.py`?

I wouldn't be surprised if there are python projects which work with both but generally no.
