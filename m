From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 1.0.0 -> 0.24.0
Date: Wed, 17 Feb 2021 20:58:03 +0000
Message-ID: <112162.c780848576@nixpkgs.nixlore.dev>
In-Reply-To: <112162@nixpkgs.nixlore.dev>
References: <112162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112162#issuecomment-780848576
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit late to the party, sorry about that.
>
>> Since Rust programs using sequoia will bring in their own copy,
>> rather than using this package, I think this package is only really
>> useful for the command line tool. So we should probably use the
>> version of the CLI, rather than the library.
>
> I'm not completely sure about that, the package provides Python
> bindings. Right now, it doesn't matter much as they do not seem
> versioned, and they are a [work in
> progress](https://gitlab.com/sequoia-pgp/sequoia/-/tree/main/ffi/lang/python). But
> that makes me a bit confused for the future, since multi-output
> packages don't support having different versions.
>
> Maybe when the bindings are stable, we will need to make a completely
> separate package for them.

Oh, I didn't realise there were also Python bindings.  I think it
depends what upstream decides to do about versioning them.  We can
always ask for them for clarification once they're more stable.
