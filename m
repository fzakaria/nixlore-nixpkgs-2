From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine: gecko 2.47.1 -> 2.47.2 and add tests
Date: Mon, 31 May 2021 19:43:45 +0000
Message-ID: <125118.c851651004@nixpkgs.nixlore.dev>
In-Reply-To: <125118@nixpkgs.nixlore.dev>
References: <125118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125118#issuecomment-851651004
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good catch. Looks like this is needed for all 6.0+ versions, so this has been broken for a while.
I have never added anything to nix tests yet, so I don't know what is good/bad there. `hello.exe` is some test executable that requires `gecko` to work?

@avnik
