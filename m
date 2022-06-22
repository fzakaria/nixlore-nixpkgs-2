From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: inherit allowedRequisites in mkDerivation
Date: Wed, 22 Jun 2022 21:20:22 +0000
Message-ID: <177326.c1163610762@nixpkgs.nixlore.dev>
In-Reply-To: <177326@nixpkgs.nixlore.dev>
References: <177326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177326#issuecomment-1163610762
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> separate PR

:+1: 

> I think you need `SSL_CERT_FILE` as well to get `fetchurl`.

Yeah, something like that, but `fetchurl` is not affected by this particular PR. The other fetchers should be done at some point, but let's start with only `fetchgit`.
