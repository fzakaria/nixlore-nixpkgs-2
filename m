From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: fix regression if no setuptools is used
Date: Sat, 08 Oct 2022 10:31:51 +0000
Message-ID: <195055.c1272288522@nixpkgs.nixlore.dev>
In-Reply-To: <195055@nixpkgs.nixlore.dev>
References: <195055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195055#issuecomment-1272288522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I converted this to an error message now. Does `pyproject` also works with projects that have a `setup.py`? Ideally users don't have too know too much about the internals to make it work.
