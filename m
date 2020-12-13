From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Sun, 13 Dec 2020 08:51:50 +0000
Message-ID: <105815.c743975193@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-743975193
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I welcome darwin support and I've been the person that upgraded _clj-kondo_ and _babashka_ the most this year.

_babashka_ can be version bumped from my side (on **graalvm-ce-20.2**) before this is merged, but _clj-kondo v2020.12.12_ fails.

So it appears that there is a dependency here from _clj-kondo_ and in a minor way for _babashka_ (due to the one-line removal).

Having two PRs open and having it depend on it one another is very messy.
I don't know the proper nixpkgs-way to untangle it. Thoughts?
