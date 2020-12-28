From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyparsing: 2.4.6 -> 2.4.7
Date: Mon, 28 Dec 2020 16:03:10 +0000
Message-ID: <107791.c751764678@nixpkgs.nixlore.dev>
In-Reply-To: <107791@nixpkgs.nixlore.dev>
References: <107791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107791#issuecomment-751764678
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yea, a successful requests build means that sphnix, pytest, and a few other critical libraries all work. Usually doesn't take too long, but looks like staging just had the gcc10 changes applied, so it has to rebuild from stdenv
