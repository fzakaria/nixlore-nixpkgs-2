From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: don't install test binaries
Date: Sat, 10 Apr 2021 06:12:56 +0000
Message-ID: <118818.r632893827@nixpkgs.nixlore.dev>
In-Reply-To: <118818@nixpkgs.nixlore.dev>
References: <118818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118818#pullrequestreview-632893827
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

PyTorch' setup script has options to disable building of tests and installation of tests. I think we should use that instead.

I will do a PR in a few minutes (it requires some other changes as well, since we are not passing options correctly.)
