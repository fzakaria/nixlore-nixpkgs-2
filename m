From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: `prepareImport`, nixos: import the flake default module
Date: Sun, 23 Oct 2022 10:32:18 +0000
Message-ID: <197215.r1152288581@nixpkgs.nixlore.dev>
In-Reply-To: <197215@nixpkgs.nixlore.dev>
References: <197215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197215#pullrequestreview-1152288581
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As I said on https://github.com/NixOS/nixpkgs/issues/196584, I don't think this should go here. It's a "policy vs mechanism" thing, we can just use functions like https://github.com/hercules-ci/flake-parts/commit/7450589a9007ba72db544849e21cf1794d91bf7f at the call-site.
