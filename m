From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 26 Apr 2021 10:56:49 +0000
Message-ID: <112928.c826737716@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-826737716
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That should be mostly independent of the machine and more sensitive of the "training inputs".

That's my expectation as well - if we can find a way to remove the current nondeterminism (adding `-j1` as tried in https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-809714907 was not sufficient...) from the training we should definitely re-enable it.
