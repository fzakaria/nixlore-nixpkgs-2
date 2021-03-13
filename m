From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.packaging: Fix cross compilation
Date: Sat, 13 Mar 2021 09:12:50 +0000
Message-ID: <116059.r611581791@nixpkgs.nixlore.dev>
In-Reply-To: <116059@nixpkgs.nixlore.dev>
References: <116059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116059#pullrequestreview-611581791
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah, no, they reverted from flit back to setuptools as build system. Forgot to make that change when bumping version.
https://github.com/pypa/packaging/blob/20.8/CHANGELOG.rst#208---2020-12-11
