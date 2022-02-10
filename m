From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azpainter: 2.1.6 -> 3.0.4
Date: Thu, 10 Feb 2022 17:06:41 +0000
Message-ID: <157548.r879163020@nixpkgs.nixlore.dev>
In-Reply-To: <157548@nixpkgs.nixlore.dev>
References: <157548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157548#pullrequestreview-879163020
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 157548` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- azpainter

Builds and runs.

---

@dtzWill ~~could you change `meta.platforms` to Linux only?
It fails on Darwin apparently.~~ It probably just needs `libiconv` on Darwin
