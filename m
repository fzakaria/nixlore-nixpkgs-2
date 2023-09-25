From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pypy{27,39}: 7.3.11 -> 7.3.12; pypy310: init at 7.3.12
Date: Mon, 25 Sep 2023 13:40:25 +0000
Message-ID: <257245.c1733735791@nixpkgs.nixlore.dev>
In-Reply-To: <257245@nixpkgs.nixlore.dev>
References: <257245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257245#issuecomment-1733735791
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For reviewers: `pypy27.passthru.tests` is expected to fail since it tries to import a few modules (like `requests`) that doesn't work in Python 2.7 anymore.
> 
> It's possible to update this test in the future?

I think it is probably better to disable it.
