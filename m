From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document disabling cargo phases in Rust builds
Date: Sat, 23 Mar 2024 01:28:24 +0000
Message-ID: <247035.c2016276681@nixpkgs.nixlore.dev>
In-Reply-To: <247035@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035#issuecomment-2016276681
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it's fine to close this PR if there is a documented way of building rust applications with different build systems.

these should still be documented, as sometimes you may want to revert one of the phases but not the others. (eg. when a package has a Makefile just for the purpose of installing files),
