From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autogen fail to build outside /nix/store
Date: Tue, 08 Dec 2020 17:11:29 +0000
Message-ID: <106165.c740771214@nixpkgs.nixlore.dev>
In-Reply-To: <106165@nixpkgs.nixlore.dev>
References: <106165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106165#issuecomment-740771214
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems exactly the same problem.

It was a problem about the RPATH contaings a path to `/tmp/build.../.libs` if I recal correctly. In my investigation it was libopts.so fault.

Can you confirm as well?
