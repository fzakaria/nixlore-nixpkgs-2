From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeroconf: disable tests when cross-compiling
Date: Wed, 13 Jan 2021 07:38:39 +0000
Message-ID: <109241.r566956162@nixpkgs.nixlore.dev>
In-Reply-To: <109241@nixpkgs.nixlore.dev>
References: <109241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109241#pullrequestreview-566956162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should happen automatically when cross-compiling. If that is not the case, there is a bug in `buildPythonPackage` (or `stdenv.mkDerivation`).
