From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: use CXX to compile C++, optimize and strip
Date: Mon, 01 Nov 2021 13:02:56 +0000
Message-ID: <143703.c956213592@nixpkgs.nixlore.dev>
In-Reply-To: <143703@nixpkgs.nixlore.dev>
References: <143703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143703#issuecomment-956213592
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash

Seems the auto strip hook simply use `$STRIP` without flags. Could you test if it work with `$STRIP $out/parser`? This would also strip the `gcc` dependency, but `-x` does not.
I don't have a darwin machine for test. If it works, welcome for another PR.
