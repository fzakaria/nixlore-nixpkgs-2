From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Wed, 04 Jan 2023 22:29:04 +0000
Message-ID: <200718.c1371502951@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1371502951
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/205190 is now merged with a much better design document and initial `lib.path.subpath.{isValid,normalise}` functions. Based on this I now opened https://github.com/NixOS/nixpkgs/pull/208887 for `lib.path.append` and https://github.com/NixOS/nixpkgs/pull/209099 for `lib.path.subpath.join`.

I might use some API descriptions and implementations from this draft PR, but this one can be closed.
