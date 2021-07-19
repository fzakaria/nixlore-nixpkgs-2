From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.graphql=5Fppx:_1.0.1_=E2=86=92_1.?= =?utf-8?q?2.0?=
Date: Mon, 19 Jul 2021 08:11:50 +0000
Message-ID: <130475.c882341286@nixpkgs.nixlore.dev>
In-Reply-To: <130475@nixpkgs.nixlore.dev>
References: <130475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130475#issuecomment-882341286
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I usually prefer to propagate less

If that's your strategy, then the reasoning makes sense. But note that this strategy is going to feel more alien to opam users where there can only be "propagated build inputs". (Anyway, I'm not opposed to it.)

This may also indicate the need for a finer grained notion of "propagated build input" in nixpkgs. One that would be propagated only to the packages using the library directly and not beyond...
