From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwid: disable tests for pythons < 3
Date: Mon, 24 Aug 2020 15:58:03 +0000
Message-ID: <95339.c679214312@nixpkgs.nixlore.dev>
In-Reply-To: <95339@nixpkgs.nixlore.dev>
References: <95339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95339#issuecomment-679214312
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I did want to ask, what does pythonImportsCheck do? I _also_ didn't know about it.

From my template:

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
