From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Sat, 06 Aug 2022 06:14:38 +0000
Message-ID: <185124.c1207157715@nixpkgs.nixlore.dev>
In-Reply-To: <185124@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#issuecomment-1207157715
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I pushed a fixup to https://github.com/NixOS/nixpkgs/commit/b95fb46dfa718f904789178bbf307dc895782e33 (well, now appears as https://github.com/NixOS/nixpkgs/pull/185124/commits/bb2150047a376d72c4dc5d175974655622f9ce3c), that fixes the `arrow-cpp` tests on darwin sandbox instead of disabling them. A second commit does the same for `pyarrow`. They both build for me now.

If you can confirm that this build on Darwin sandbox, then it should be ready to be merged.

But the branch really needs a cleanup @cpcloud, several commits can be squashed.
