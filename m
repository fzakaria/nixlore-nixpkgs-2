From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: URL encoder/decoder CLI utility
Date: Tue, 12 Sep 2023 09:31:22 +0000
Message-ID: <254710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254710
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

It would be useful to have a simple CLI utility to encode/decode URLs, with at least the features mentioned by various people in [this Stack Overflow Q&A session](https://stackoverflow.com/q/6250698/96588):

- `urlencode` command which supports input at least via standard input (`echo foo | urlencode`), but ideally also via arguments (`urlencode [options] [--] foo`).
- Ditto `urldecode` command, rather than having a `--decode` argument like [this tool](https://github.com/dead10ck/urlencode).
- Should handle NUL in input and output.
- Should have localisation support. That is, strings should be dealt with according to the `LC_CTYPE` locale at runtime.
- Should allow controlling whether the space character should be encoded as `+` or `%20`.
- Speed is not much of a concern. The vast majority of uses will probably be with strings shorter than 1,000 characters, and as long as that can be handled within a few millis that's good enough.

If nobody knows of such a tool I *might* eventually have time to build it.

**Metadata**

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254710
