From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] [treewide]: drop some packages that have been broken for over a year
Date: Fri, 11 Dec 2020 16:17:03 +0000
Message-ID: <106625.c743286522@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625#issuecomment-743286522
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before merging this, someone should maybe check if any of these packages haven open PRs that fix them, that just got stuck.

I assume and hope that this is not the case, but it should probably be done anyways.

Oh and I forgot to mention that this is actually a relatively conservative estimate/implementation. It only handles packages for which `.meta.position` returns something useful and I generally tried to err on the side of caution.
