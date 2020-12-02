From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Wed, 02 Dec 2020 01:49:53 +0000
Message-ID: <105615.c736933862@nixpkgs.nixlore.dev>
In-Reply-To: <105615@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#issuecomment-736933862
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ecl.pyx` is also intermittently segfaulting on the CI build (it passed before I pushed sagedoc changes which have nothing to do with ECL). A trac search returns nothing, and I can't reproduce the failure locally.

Update: This was a GC problem and is now fixed (see below).
