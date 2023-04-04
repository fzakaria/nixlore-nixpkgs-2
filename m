From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: fix build
Date: Tue, 04 Apr 2023 01:05:57 +0000
Message-ID: <224385.c1495197661@nixpkgs.nixlore.dev>
In-Reply-To: <224385@nixpkgs.nixlore.dev>
References: <224385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224385#issuecomment-1495197661
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do what @ambroisie says.

> python3Packages.django-crispy-forms_1_14

We can only support one version of a package in the python package set due to the limitations of PYTHONPATH.
