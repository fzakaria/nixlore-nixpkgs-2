From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Sat, 30 Apr 2022 18:03:15 +0000
Message-ID: <157129.c1114029148@nixpkgs.nixlore.dev>
In-Reply-To: <157129@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#issuecomment-1114029148
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my late response...

@eliasnaur I imported fixes from your PR.  Thanks!
`wasm` target is broken rn because I couldn't find a way to compile `wasi-libc`. `smoketest` reported no errors(except wasm). Also tested `avr` target and it works as expected.
