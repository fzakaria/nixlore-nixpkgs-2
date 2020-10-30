From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deeptools,tebreak,python3Packages.cnvkit,python3Packages.HTSeq: Fix test
Date: Fri, 30 Oct 2020 19:00:26 +0000
Message-ID: <102140.c719739419@nixpkgs.nixlore.dev>
In-Reply-To: <102140@nixpkgs.nixlore.dev>
References: <102140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102140#issuecomment-719739419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That depends on how the tests should be run. `buildPythonPackage` has a default runner, but the default is often not sufficient. Check the source / sdist for tests.

The pypi tar balls often don't contain tests. I switch to the GitHub ones.

We should really pay more attention to this in the future when updating/adding packages.
