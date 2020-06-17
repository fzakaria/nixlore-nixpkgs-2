From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbconvert: add missing dependency
Date: Wed, 17 Jun 2020 14:47:57 +0000
Message-ID: <90629.c645421196@nixpkgs.nixlore.dev>
In-Reply-To: <90629@nixpkgs.nixlore.dev>
References: <90629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90629#issuecomment-645421196
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the error its the package bleach that is missing the dependency.
Proposed fix https://github.com/NixOS/nixpkgs/pull/90678, please test it.
Interesting though that somehow the dependency is passed through via other dependencies for Linux but not Darwin.
