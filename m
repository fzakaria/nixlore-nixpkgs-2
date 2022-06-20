From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Mon, 20 Jun 2022 14:28:46 +0000
Message-ID: <175919.c1160517475@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1160517475
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, we don't have to. We have fancy package overwrites for things outside of pythonPackages https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#overriding-python-packages-overriding-python-packages

Ah yes right, that can one can be used here.

Just fixed that, sorted the lines you wanted, squashed, upgraded healthchecks to the latest release, ran the tests locally and force-pushed. Let me know what you think @SuperSandro2000

EDIT: I could not re-produce the ofborg error until it finally dawned to me, that rebasing on master might be a good idea. Could reproduce the latest ofborg error (no cffi) and fixed it locally. Hope ofborg is happy now :)
