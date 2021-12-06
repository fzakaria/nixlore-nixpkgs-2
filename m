From: "Retrodynen" <Retrodynen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex broken in master
Date: Mon, 06 Dec 2021 05:00:06 +0000
Message-ID: <148780.c986439194@nixpkgs.nixlore.dev>
In-Reply-To: <148780@nixpkgs.nixlore.dev>
References: <148780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148780#issuecomment-986439194
X-GitHub-Login: Retrodynen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was due to a new default in [Git 2.34](https://git-annex.branchable.com/bugs/git_2.34__58___some_conflict_resolution_unit_tests_fail/) 

Appears fixed in [8.20211123](https://git-annex.branchable.com/news/version_8.20211123/)

I'm new to NixOS so not sure the best procedure in updating the version used in the hackage part of nixpkgs but hopefully the above helps somewhat.
