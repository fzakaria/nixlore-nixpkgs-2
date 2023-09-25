From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pypy{27,39}: 7.3.11 -> 7.3.12; pypy310: init at 7.3.12
Date: Mon, 25 Sep 2023 13:39:46 +0000
Message-ID: <257245.c1733734598@nixpkgs.nixlore.dev>
In-Reply-To: <257245@nixpkgs.nixlore.dev>
References: <257245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257245#issuecomment-1733734598
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reviewers: `pypy27.passthru.tests` is expected to fail since it tries to import a few modules (like `requests`) that doesn't work in Python 2.7 anymore.

It's possible to update this test in the future?
