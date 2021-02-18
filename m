From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.astroid: 2.4.2 -> 2.5.0
Date: Thu, 18 Feb 2021 20:17:45 +0000
Message-ID: <112908.c781609372@nixpkgs.nixlore.dev>
In-Reply-To: <112908@nixpkgs.nixlore.dev>
References: <112908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112908#issuecomment-781609372
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest pylint release (2.6.2, 2 days ago) is apparently not yet compatible with astroid 2.5.0.

https://github.com/PyCQA/pylint/compare/pylint-2.6.0...pylint-2.6.2#diff-91c5b46dc84a94604a4e4d0caed9bf85590a2eddbb12d2e8dc80badf324a9dfbR8

> TLDR : We've released astroid 2.5 yesterday which caused the problem with 2.6 that we had to fix, and we're going to release 2.7 very soon (once we make sure there is no problem with astroid 2.5 by checking the issues that were reported today).

https://github.com/PyCQA/pylint/issues/4099#issuecomment-780086037 (2 days ago)
