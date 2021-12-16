From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cypress: EACCESS when running project in browser
Date: Thu, 16 Dec 2021 20:33:28 +0000
Message-ID: <122425.c996173977@nixpkgs.nixlore.dev>
In-Reply-To: <122425@nixpkgs.nixlore.dev>
References: <122425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122425#issuecomment-996173977
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Some work has been done upstream, but it does [not](https://github.com/cypress-io/cypress/issues/18893) seem to be complete yet, or a new regression happened.

We do have a regression test for the electron backend in `passthru.tests`, but we should also run it with Chromium and Firefox.
