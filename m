From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update misleading checkPhase
Date: Thu, 20 Oct 2022 21:42:44 +0000
Message-ID: <188522.c1286189277@nixpkgs.nixlore.dev>
In-Reply-To: <188522@nixpkgs.nixlore.dev>
References: <188522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188522#issuecomment-1286189277
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So after looking into this a bit more it seems like calling [`testthat::test_{local,package}`](https://testthat.r-lib.org/reference/test_dir.html) might be the way to go. `testthat` has a number of dependencies -- not sure how it compares to `pytest` but at least less than full `devtools`.

Probably better than us rolling our own from scratch and having to maintain it. Doesn't look too bad in terms of dependencies.
