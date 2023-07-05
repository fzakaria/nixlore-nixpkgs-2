From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Wed, 05 Jul 2023 09:59:36 +0000
Message-ID: <220325.r1514126374@nixpkgs.nixlore.dev>
In-Reply-To: <220325@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#pullrequestreview-1514126374
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like you have been mixing up the package name. In the module, you are referencing the package as `pkgs.gitlab-elasticsearch-indexer` whereas in `pkgs/` you define the package as `gitlab-elasticsearch-worker`.

I suggest renaming the package to `gitlab-elasticsearch-indexer`.
