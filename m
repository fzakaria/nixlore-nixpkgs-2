From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.epiphany frequently crashes in webprocess
Date: Sat, 26 Sep 2020 12:32:59 +0000
Message-ID: <98819.c699489770@nixpkgs.nixlore.dev>
In-Reply-To: <98819@nixpkgs.nixlore.dev>
References: <98819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98819#issuecomment-699489770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `separateDebugInfo` how exactly do I get all the symbols?

IIRC, you need to add `separateDebugInfo` to the library in the closure of Epiphany, and then also install the same library to `environment.systemPackages` for the debug info to be picked up by gdb.
