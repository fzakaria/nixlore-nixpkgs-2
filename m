From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: 8.20210630 -> 8.20210714
Date: Sat, 17 Jul 2021 05:52:28 +0000
Message-ID: <130403.c881836030@nixpkgs.nixlore.dev>
In-Reply-To: <130403@nixpkgs.nixlore.dev>
References: <130403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130403#issuecomment-881836030
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu it is generally easier for us if haskell-related fixes go to the `haskell-updates` branch.  Although you're right that it sometimes take a few days for those fixes to reach `master`.

How critical of an update is this?  Is `git-annex` completely unusable right now?  Or is this a critical security update?

(_edit_: I just fixed this on `haskell-updates` in cd1fedf77b8 on https://github.com/NixOS/nixpkgs/pull/130424.)
