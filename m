From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Sat, 12 Nov 2022 18:28:12 +0000
Message-ID: <200718.c1312545261@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1312545261
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aakropotkin You're talking about your functions, but you didn't show me any boilerplate. Should I assume that you just use the term very liberally?

> For example simplifying `././../foo/../bar` -> `../bar`.

These are already equivalent path values. Why would they be strings?

> markers in the base functor for "is this subtree locked?"

What does this mean?

> "make sure nobody uses .. above basedir"

I have a well tested `pathHasPrefix` function for this in https://github.com/NixOS/nixpkgs/pull/112083. It does not require relative paths.

> pre-process dirs

What kind of preprocessing?
