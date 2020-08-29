From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3.pkgs.pyexcel: init at 0.6.4
Date: Sat, 29 Aug 2020 00:43:02 +0000
Message-ID: <96483.r478082619@nixpkgs.nixlore.dev>
In-Reply-To: <96483@nixpkgs.nixlore.dev>
References: <96483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96483#pullrequestreview-478082619
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for packages that can't run tests, do you mind adding `pythonImportsCheck`?

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
