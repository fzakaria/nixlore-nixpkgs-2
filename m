From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gssapi: fix tests, 1.6.2 -> 1.6.9
Date: Sun, 20 Sep 2020 23:15:46 +0000
Message-ID: <97873.c695849004@nixpkgs.nixlore.dev>
In-Reply-To: <97873@nixpkgs.nixlore.dev>
References: <97873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97873#issuecomment-695849004
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well ok, suppose that just means I've got to disable the tests for python 3.8 then

Yea, that seems fine



> On that note, it would be pretty useful to be able to introspect into packages to see if they're "disabled", allowing us to switch on that condition rather than replicate the logic of "`shouldbe` doesn't work on python 3.8" here.

The problem is that "disabling" a package just correlates to throwing an error. And this is kind of an "exceptional" problem, as most upstreams aren't completely dead.

It's unfortunate that upstream invested so much in an upstream library.
