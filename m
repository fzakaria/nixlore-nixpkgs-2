From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-21.05-darwin upgrade python 3.9.4 -> 3.9.6
Date: Mon, 09 Aug 2021 11:13:52 +0000
Message-ID: <133199.c895139719@nixpkgs.nixlore.dev>
In-Reply-To: <133199@nixpkgs.nixlore.dev>
References: <133199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133199#issuecomment-895139719
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt, python update is needed, because jupyter is not working with current version on MacOS BigSur and you cannot change python as an "application developer" though overrides, because you end up with duplicated package error.

Python 3.10 is not supported by jupyter or its dependencies yet, so current state is pretty bad for python.
