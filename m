From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Mon, 23 May 2022 23:14:30 +0000
Message-ID: <140271.c1135225284@nixpkgs.nixlore.dev>
In-Reply-To: <140271@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#issuecomment-1135225284
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, did the following things:

- Added an error message for users of `somePlatform.isCompatible`, didn't blow up ofborg, so I hope it'll cause no problems. If not it's easy to remove.
- Rebased on `master`, release notes now work properly
- Fixed a typo in the comment for `isCompatible`

Merging now before the manual starts having merge conflicts.
