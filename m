From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convince upstream packages to use pkg-config
Date: Wed, 01 Feb 2023 12:03:22 +0000
Message-ID: <107647.c1411946068@nixpkgs.nixlore.dev>
In-Reply-To: <107647@nixpkgs.nixlore.dev>
References: <107647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107647#issuecomment-1411946068
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth's recent work

I've started a json file, package set and test set in order to track pkg-config modules in Nixpkgs. It can be used by expression-generating tools to automatically find dependencies.
 - https://github.com/NixOS/nixpkgs/pull/212282

It's only a start. We could improve it with automation
 - https://github.com/NixOS/nixpkgs/issues/212290

From what I've heard, repology is interested in reusing our pkg-config metadata to enrich their package database. This cross-referencing will make pkg-config more useful in the context of other packaging systems as well.
 - https://github.com/repology/repology-updater/issues/1309

I was only able to spend a limited amount of time on this, so I invite anyone to help the pkg-config effort.
