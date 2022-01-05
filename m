From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-linter: init at 0.2.5
Date: Wed, 05 Jan 2022 09:23:05 +0000
Message-ID: <149873.c1005514196@nixpkgs.nixlore.dev>
In-Reply-To: <149873@nixpkgs.nixlore.dev>
References: <149873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149873#issuecomment-1005514196
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval

Yes, ofborg has some checks (including building the package on changes), but for some reasons these tests failed.

You can run tests locally:
- `nix-build -A kube-linter.tests`
