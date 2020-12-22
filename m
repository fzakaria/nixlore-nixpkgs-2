From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-utils: fix for python2.7
Date: Tue, 22 Dec 2020 18:20:51 +0000
Message-ID: <107415.c749701789@nixpkgs.nixlore.dev>
In-Reply-To: <107415@nixpkgs.nixlore.dev>
References: <107415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107415#issuecomment-749701789
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a test only dependency, setting `doCheck = false` for Python 2.7 prevents nix from evaluating `pytest-flakes` and thus gets rid of the error for `python27Packages`.
