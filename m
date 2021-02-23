From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Tue, 23 Feb 2021 07:10:14 +0000
Message-ID: <112928.c783962991@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-783962991
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baloo right, I did the same in https://github.com/NixOS/nixpkgs/pull/107965/.

Ideally, we would not have a `reproducibleBuild` parameter, because it should always be, but indeed in order to be clear its needed for the assert.
