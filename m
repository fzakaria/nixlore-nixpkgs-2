From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.13p3 -> 1.9.14p3
Date: Sat, 12 Aug 2023 15:49:52 +0000
Message-ID: <240681.c1675972985@nixpkgs.nixlore.dev>
In-Reply-To: <240681@nixpkgs.nixlore.dev>
References: <240681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240681#issuecomment-1675972985
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like dropping the backported https://github.com/sudo-project/sudo/commit/760c9c11074cb921ecc0da9fbb5f0a12afd46233.patch patch alone seems to restore newline behaviour for me.
