From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: 0.36 -> 0.36.1
Date: Thu, 11 Feb 2021 18:43:38 +0000
Message-ID: <112710.c777706448@nixpkgs.nixlore.dev>
In-Reply-To: <112710@nixpkgs.nixlore.dev>
References: <112710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112710#issuecomment-777706448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin:

```
......................................................................................................E....E.................................

....

Pending:
  Code gen: lib codegens lib var set and get
  Code gen: primitives codegens pointer of int
  Code gen: primitives sums two numbers out of an [] of Number
  Semantic: cast casts from union to incompatible union gives error
  Semantic: def overload restricts on generic type with free type arg
  Semantic: def overload restricts on generic type without type arg
  Semantic: instance var doesn't infer type to be nilable if using self.class in call in assign
  Semantic: pointer allows using pointer with subclass
  Semantic: primitives types pointer of int

Failures:

  1) Crystal::Command::FormatCommand formats stdin (bug + show-backtrace)

Error running at_exit handler: Nil assertion failed
┏━ Currently building:
┃ ▶ crystal-0.32.1 ⏲ 00:18:33
┣━━━ Builds                │
┗━ 𝚺 a▶   1 │ ✔   0 │⏳   4 │ ⏲ 00:18:35
```
