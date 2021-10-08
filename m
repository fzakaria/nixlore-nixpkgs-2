From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Fri, 08 Oct 2021 01:36:09 +0000
Message-ID: <140627.c938270488@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-938270488
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.pyls-mypy` depends on `python3Packages.python-language-server` which [does not support python39](https://github.com/palantir/python-language-server/issues/896#issuecomment-752790868). So `pyls-mypy` only builds using Python38 (or lower?).

I haven't fixed `python3Packages.algebraic-data-types`.
On [release page](https://github.com/jspahrsummers/adt/releases/tag/v0.2.1), it says it only supports `mypy 0.812`.
I have upgraded it's dependency (hypothesis) to see if it could prove helpful. But no luck.
