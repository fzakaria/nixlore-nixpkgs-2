From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: fix regression if no setuptools is used
Date: Sat, 08 Oct 2022 08:29:12 +0000
Message-ID: <195055.c1272265127@nixpkgs.nixlore.dev>
In-Reply-To: <195055@nixpkgs.nixlore.dev>
References: <195055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195055#issuecomment-1272265127
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's indeed a terrible error message given all the indirection with hooks.

I understand it is convenient to have things "just work", but in this case that is just postponing what ought to be done. The default is currently `setuptools` but I hope to change that for 22.11 to either `pyproject`, or removing the default entirely. Making this change will break those expressions anyway.
