From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-appbuilder: 2.3.0 -> 3.1.1
Date: Tue, 19 Jan 2021 23:05:36 +0000
Message-ID: <109986.c763199828@nixpkgs.nixlore.dev>
In-Reply-To: <109986@nixpkgs.nixlore.dev>
References: <109986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109986#issuecomment-763199828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drewrisinger Just do `git fetch upstream pull/109986/head && git checkout FETCH_HEAD`.

We always test with nixpkgs-review against the current master to not miss any regressions since you created the PR. If virtualenv is broken on master than this needs a fix before we can build and fully review your PR.
