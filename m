From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: fix rust cross-compile
Date: Sat, 06 Jun 2020 02:39:21 +0000
Message-ID: <89582.c639962212@nixpkgs.nixlore.dev>
In-Reply-To: <89582@nixpkgs.nixlore.dev>
References: <89582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89582#issuecomment-639962212
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refs
- https://stackoverflow.com/questions/15670169/what-is-difference-between-sjlj-vs-dwarf-vs-seh 
- https://github.com/Martchus/PKGBUILDs/issues/56

In the end building sjlj for x86_64 will just cause a forced performance penalty, as well as make building `rustc` impossible.
