From: "borkdude" <borkdude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Fri, 04 Dec 2020 09:31:39 +0000
Message-ID: <105815.c738676740@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-738676740
X-GitHub-Login: borkdude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stevana Same thing: https://github.com/borkdude/clj-kondo/blob/master/doc/build.md

Clj-kondo has a hard dependency on `borkdude/clj-reflector-graal-java11-fix` "0.0.1-graalvm-20.2.0".
You could try to override that dep for the nixOS build, otherwise it likely won't compile with 20.3.0. I'm surprised babashka does work with 20.3.0.
