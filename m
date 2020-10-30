From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deeptools,tebreak,python3Packages.cnvkit,python3Packages.HTSeq: Fix test
Date: Fri, 30 Oct 2020 18:33:56 +0000
Message-ID: <102140.c719726544@nixpkgs.nixlore.dev>
In-Reply-To: <102140@nixpkgs.nixlore.dev>
References: <102140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102140#issuecomment-719726544
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I did no mistake they all have zero tests indicated by Ran 0 tests in 0.000s.

That depends on how the tests should be run. `buildPythonPackage` has a default runner, but the default is often not sufficient. Check the source / sdist for tests.
