From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Draft] Make python310Packages usable
Date: Tue, 13 Oct 2020 16:40:42 +0000
Message-ID: <100389.c707867791@nixpkgs.nixlore.dev>
In-Reply-To: <100389@nixpkgs.nixlore.dev>
References: <100389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100389#issuecomment-707867791
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the python community doesn't have a standard way to package and install wheels with python3.10.

Seeing as the PR for fixing it at the interpreter level has been open for almost 6 months (and the PR has larger ramifications for people who rely on the behavior of `_python_version_nodot`); I'm guessing the wheel package will likely have to include `cp310` as a valid python-tag. Even though it is ambiguous `3.10` vs `31.0` vs `3.1.0`. However, (to play devil's advocate) that was true of previous versions as well `3.6` vs `36.`.
