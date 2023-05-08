From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: wrap phase running actions of genericBuild into a function
Date: Mon, 08 May 2023 07:22:29 +0000
Message-ID: <230468.r1416263220@nixpkgs.nixlore.dev>
In-Reply-To: <230468@nixpkgs.nixlore.dev>
References: <230468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230468#pullrequestreview-1416263220
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That looks good (although I barely know anything about the intrinsics of stdenv, so don't trust me too much on that).

Wrt https://github.com/NixOS/nix/issues/6202, note however that we probably wouldn't be able to use this for some time as we can't rely on people using a brand new nixpkgs

Reviewed-by: thufschmitt <thufschmitt@users.noreply.github.com>
