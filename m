From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Fri, 15 Jan 2021 10:10:21 +0000
Message-ID: <104920.c760800647@nixpkgs.nixlore.dev>
In-Reply-To: <104920@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#issuecomment-760800647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we, like, get this merged?

No, because ``nix-build -E "with import ./. {}; herbstluftwm.override { withDoc = false; }"`` does not build because the tests in ``tests/test_doc.py`` are failing. That should be fixed and the not required assertion and ``? null`` should be removed.
