From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sh: disable flaky tests
Date: Mon, 07 Nov 2022 01:14:27 +0000
Message-ID: <199441.c1304966212@nixpkgs.nixlore.dev>
In-Reply-To: <199441@nixpkgs.nixlore.dev>
References: <199441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199441#issuecomment-1304966212
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytest is compatible with unittest, so you can use `pytestCheckHook` instead with `pytestFlagsArray = [ "test.py" ];`. Then you can use `disabledTests` and purge the patch files.
