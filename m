From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 09:12:10 +0000
Message-ID: <231960.c1547479846@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1547479846
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Can't you folks just make four different `lld-${flavor}` wrappers for the four approved flavors?
>
> We went down this route first but my understanding is that `rustc` makes this a little more annoying to use; i.e. you have to specify `-C linker` and `-C linker-flavor` because (AIUI) there's no way to nudge `rustc` into using `lld-link` via `-C linker-flavor` (as mentioned in the [docs Alyssa linked](https://doc.rust-lang.org/nightly/rustc/codegen-options/index.html#linker-flavor)).

Yeah, I don't like this interface either, but I don't like lots of interfaces that are out there in the world.  We don't get to decide which interfaces get adopted, and this one sadly has been.
