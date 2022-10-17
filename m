From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: fix regression if no setuptools is used
Date: Mon, 17 Oct 2022 16:09:12 +0000
Message-ID: <195055.c1281114293@nixpkgs.nixlore.dev>
In-Reply-To: <195055@nixpkgs.nixlore.dev>
References: <195055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195055#issuecomment-1281114293
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I converted this to an error message now. Does `pyproject` also works with projects that have a `setup.py`? Ideally users don't have too know too much about the internals to make it work.

Yes and no. `pyproject` projects can use `setuptools` as backend (`setup.py`), but then `setuptools` needs to be explicitly added to `nativeBuildInputs`.
