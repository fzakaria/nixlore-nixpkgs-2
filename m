From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.brotlicffi: fix for python < 3.6 the same way the upstream does
Date: Sun, 31 Oct 2021 09:36:39 +0000
Message-ID: <143758.c955667180@nixpkgs.nixlore.dev>
In-Reply-To: <143758@nixpkgs.nixlore.dev>
References: <143758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143758#issuecomment-955667180
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still some applications that need the Python 2 machinery like
Natron (I know it's somewhat their problem).

And since brotlicffi explicitly has enum34 as a dependency for old Python
versions, it made sense to me to do it in nixpkgs as well. Otherwise we
could drop enum34 from nixpkgs completely.
