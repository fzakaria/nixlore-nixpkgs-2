From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Update Haskell package set to LTS 16.1 (plus other fixes)
Date: Sat, 13 Jun 2020 13:42:16 +0000
Message-ID: <90032.c643625625@nixpkgs.nixlore.dev>
In-Reply-To: <90032@nixpkgs.nixlore.dev>
References: <90032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90032#issuecomment-643625625
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to build stack (as part of ZuriHac).

The `x509-validation` test suite hangs and the `tls` test suite fails. Without them, stack builds. Should I disable the breaking test suites, or dig further?

`cabal-install` builds without any issues.
